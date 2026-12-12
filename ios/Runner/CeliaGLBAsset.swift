import Foundation
import SceneKit
import simd
import UIKit

/// Minimal glTF 2.0 / GLB reader for Celia's bundled avatar.
///
/// Supports triangle meshes, base-color textures, morph targets, and skins
/// (enough for VRoid face lip-sync + procedural idle / spring bones).
final class CeliaGLBAsset {
  private let json: [String: Any]
  private let bin: Data

  /// Morph target names as declared by the model, when it declares them.
  private(set) var morphTargetNames: [String] = []

  /// Bone / joint nodes keyed by glTF node name (J_Bip_*, J_Sec_*).
  private(set) var boneNodesByName: [String: SCNNode] = [:]

  /// Bone nodes keyed by glTF node index (for animation channels).
  private(set) var boneNodesByIndex: [Int: SCNNode] = [:]

  /// Embedded Idle clip (standing + breathe), if present in the GLB.
  private(set) var animations: [CeliaGltfAnimation] = []
  var idleAnimation: CeliaGltfAnimation? {
    animations.first { $0.name.lowercased() == "idle" } ?? animations.first
  }

  /// Assembled byte by byte: a 4-byte chunk header sits at an arbitrary offset,
  /// and `load(as:)` traps on unaligned access.
  private static func uint32LE(_ data: Data, at offset: Int) -> UInt32 {
    let bytes = [UInt8](data.subdata(in: offset..<(offset + 4)))
    return UInt32(bytes[0])
      | UInt32(bytes[1]) << 8
      | UInt32(bytes[2]) << 16
      | UInt32(bytes[3]) << 24
  }

  init(data: Data) throws {
    guard data.count >= 12 else {
      throw CeliaGLBError.invalidFile("GLB too short")
    }
    let magic = data.subdata(in: 0..<4)
    guard magic == Data([0x67, 0x6C, 0x54, 0x46]) else { // glTF
      throw CeliaGLBError.invalidFile("Not a GLB file")
    }

    var offset = 12
    var jsonObject: [String: Any]?
    var binChunk = Data()

    while offset + 8 <= data.count {
      let chunkLength = Int(CeliaGLBAsset.uint32LE(data, at: offset))
      let chunkType = data.subdata(in: (offset + 4)..<(offset + 8))
      offset += 8
      guard offset + chunkLength <= data.count else {
        throw CeliaGLBError.invalidFile("Chunk overruns file")
      }
      let chunk = data.subdata(in: offset..<(offset + chunkLength))
      offset += chunkLength

      if chunkType == Data([0x4A, 0x53, 0x4F, 0x4E]) { // JSON
        jsonObject = try JSONSerialization.jsonObject(with: chunk) as? [String: Any]
      } else if chunkType == Data([0x42, 0x49, 0x4E, 0x00]) { // BIN
        binChunk = chunk
      }
    }

    guard let json = jsonObject else {
      throw CeliaGLBError.invalidFile("Missing JSON chunk")
    }
    self.json = json
    self.bin = binChunk
  }

  func makeSceneRoot(preferredMorphNames: [String]) throws -> SCNNode {
    let root = SCNNode()
    root.name = "celia_root"

    let meshes = json["meshes"] as? [[String: Any]] ?? []
    let materials = json["materials"] as? [[String: Any]] ?? []
    let nodeDefs = json["nodes"] as? [[String: Any]] ?? []
    let skins = json["skins"] as? [[String: Any]] ?? []
    let scenes = json["scenes"] as? [[String: Any]] ?? []
    let sceneIndex = json["scene"] as? Int ?? 0
    let sceneNodes = (scenes.indices.contains(sceneIndex)
      ? scenes[sceneIndex]["nodes"] as? [Int]
      : nil) ?? Array(nodeDefs.indices)

    // Pass 1: empty nodes with local transforms (so skins can resolve bones).
    var scnNodes: [SCNNode] = []
    scnNodes.reserveCapacity(nodeDefs.count)
    boneNodesByName = [:]
    boneNodesByIndex = [:]
    for (index, def) in nodeDefs.enumerated() {
      let node = SCNNode()
      node.name = def["name"] as? String
      applyTransform(def, to: node)
      scnNodes.append(node)
      boneNodesByIndex[index] = node
      if let name = node.name, !name.isEmpty {
        boneNodesByName[name] = node
      }
    }

    // Pass 2: hierarchy (each child has one parent in well-formed glTF).
    var hasParent = Array(repeating: false, count: scnNodes.count)
    for (index, def) in nodeDefs.enumerated() {
      guard let children = def["children"] as? [Int] else { continue }
      for childIndex in children where scnNodes.indices.contains(childIndex) {
        scnNodes[index].addChildNode(scnNodes[childIndex])
        hasParent[childIndex] = true
      }
    }

    // Pass 3: scene roots.
    for nodeIndex in sceneNodes where scnNodes.indices.contains(nodeIndex) {
      if scnNodes[nodeIndex].parent == nil {
        root.addChildNode(scnNodes[nodeIndex])
      }
    }
    // Orphan nodes (should be rare) still need a parent.
    for (index, node) in scnNodes.enumerated() where !hasParent[index] && node.parent == nil {
      root.addChildNode(node)
    }

    // Pass 4: meshes + optional skins.
    for (index, def) in nodeDefs.enumerated() {
      guard let meshIndex = def["mesh"] as? Int, meshes.indices.contains(meshIndex) else {
        continue
      }
      let skinIndex = def["skin"] as? Int
      try attachMesh(
        to: scnNodes[index],
        meshDef: meshes[meshIndex],
        materials: materials,
        preferredMorphNames: preferredMorphNames,
        skinIndex: skinIndex,
        skins: skins,
        scnNodes: scnNodes
      )
    }

    animations = (try? parseAnimations()) ?? []
    return root
  }

  private func parseAnimations() throws -> [CeliaGltfAnimation] {
    let animations = json["animations"] as? [[String: Any]] ?? []
    return try animations.compactMap { animDef in
      try parseOneAnimation(animDef)
    }
  }

  private func parseOneAnimation(_ animDef: [String: Any]) throws -> CeliaGltfAnimation? {
    let samplers = animDef["samplers"] as? [[String: Any]] ?? []
    let channelDefs = animDef["channels"] as? [[String: Any]] ?? []
    var channels: [CeliaGltfAnimation.Channel] = []
    for channelDef in channelDefs {
      guard
        let samplerIndex = channelDef["sampler"] as? Int,
        samplers.indices.contains(samplerIndex),
        let target = channelDef["target"] as? [String: Any],
        let nodeIndex = target["node"] as? Int,
        (target["path"] as? String) == "rotation"
      else { continue }
      let sampler = samplers[samplerIndex]
      guard
        let input = sampler["input"] as? Int,
        let output = sampler["output"] as? Int
      else { continue }
      let times = try floatScalarArray(accessorIndex: input)
      let quats = try float4Array(accessorIndex: output)
      guard times.count == quats.count, times.count >= 2 else { continue }
      let rotations = quats.map {
        simd_quatf(ix: $0.x, iy: $0.y, iz: $0.z, r: $0.w)
      }
      channels.append(
        CeliaGltfAnimation.Channel(
          nodeIndex: nodeIndex,
          times: times,
          rotations: rotations
        )
      )
    }
    guard !channels.isEmpty else { return nil }
    return CeliaGltfAnimation(
      name: animDef["name"] as? String ?? "Idle",
      channels: channels
    )
  }

  private func floatScalarArray(accessorIndex: Int) throws -> [Float] {
    let (data, count, _) = try accessorBytes(accessorIndex: accessorIndex)
    var values: [Float] = []
    values.reserveCapacity(count)
    data.withUnsafeBytes { raw in
      let floats = raw.bindMemory(to: Float.self)
      for i in 0..<count {
        values.append(floats[i])
      }
    }
    return values
  }

  private func applyTransform(_ def: [String: Any], to node: SCNNode) {
    if let matrix = def["matrix"] as? [Double], matrix.count == 16 {
      node.transform = SCNMatrix4(
        m11: Float(matrix[0]), m12: Float(matrix[1]), m13: Float(matrix[2]),
        m14: Float(matrix[3]),
        m21: Float(matrix[4]), m22: Float(matrix[5]), m23: Float(matrix[6]),
        m24: Float(matrix[7]),
        m31: Float(matrix[8]), m32: Float(matrix[9]), m33: Float(matrix[10]),
        m34: Float(matrix[11]),
        m41: Float(matrix[12]), m42: Float(matrix[13]), m43: Float(matrix[14]),
        m44: Float(matrix[15])
      )
      return
    }
    if let t = def["translation"] as? [Double], t.count == 3 {
      node.position = SCNVector3(Float(t[0]), Float(t[1]), Float(t[2]))
    }
    if let s = def["scale"] as? [Double], s.count == 3 {
      node.scale = SCNVector3(Float(s[0]), Float(s[1]), Float(s[2]))
    }
    if let r = def["rotation"] as? [Double], r.count == 4 {
      node.orientation = SCNVector4(
        Float(r[0]), Float(r[1]), Float(r[2]), Float(r[3])
      )
    }
  }

  private func attachMesh(
    to parent: SCNNode,
    meshDef: [String: Any],
    materials: [[String: Any]],
    preferredMorphNames: [String],
    skinIndex: Int?,
    skins: [[String: Any]],
    scnNodes: [SCNNode]
  ) throws {
    let primitives = meshDef["primitives"] as? [[String: Any]] ?? []
    let targetNames =
      (meshDef["extras"] as? [String: Any])?["targetNames"] as? [String]
      ?? preferredMorphNames

    var bones: [SCNNode] = []
    var ibmValues: [NSValue] = []
    if let skinIndex, skins.indices.contains(skinIndex) {
      let skin = skins[skinIndex]
      let jointIndices = skin["joints"] as? [Int] ?? []
      bones = jointIndices.compactMap { scnNodes.indices.contains($0) ? scnNodes[$0] : nil }
      if let ibmAccessor = skin["inverseBindMatrices"] as? Int {
        let mats = try float16Array(accessorIndex: ibmAccessor)
        ibmValues = mats.map { NSValue(scnMatrix4: $0) }
      }
      if ibmValues.count != bones.count {
        // Fall back to identity IBMs rather than crashing the viewer.
        ibmValues = bones.map { _ in NSValue(scnMatrix4: SCNMatrix4Identity) }
      }
    }

    for (primIndex, primitive) in primitives.enumerated() {
      let child = try makePrimitiveNode(
        primitive: primitive,
        materials: materials,
        targetNames: targetNames,
        name: "\(parent.name ?? "mesh")_\(primIndex)",
        bones: bones,
        ibmValues: ibmValues
      )
      parent.addChildNode(child)
    }
  }

  private func makePrimitiveNode(
    primitive: [String: Any],
    materials: [[String: Any]],
    targetNames: [String],
    name: String,
    bones: [SCNNode],
    ibmValues: [NSValue]
  ) throws -> SCNNode {
    let attributes = primitive["attributes"] as? [String: Any] ?? [:]
    guard let positionAccessor = attributes["POSITION"] as? Int else {
      throw CeliaGLBError.invalidFile("Primitive missing POSITION")
    }

    let positions = try float3Array(accessorIndex: positionAccessor)
    let normals: [SIMD3<Float>]
    if let normalAccessor = attributes["NORMAL"] as? Int {
      normals = try float3Array(accessorIndex: normalAccessor)
    } else {
      normals = Array(repeating: SIMD3<Float>(0, 1, 0), count: positions.count)
    }

    var uvs: [SIMD2<Float>] = []
    if let uvAccessor = attributes["TEXCOORD_0"] as? Int {
      uvs = try float2Array(accessorIndex: uvAccessor)
    }
    if uvs.count != positions.count {
      uvs = []
    }

    let indices: [UInt32]
    if let indicesAccessor = primitive["indices"] as? Int {
      indices = try indexArray(accessorIndex: indicesAccessor)
    } else {
      indices = (0..<UInt32(positions.count)).map { $0 }
    }

    let normalSource = vectorSource(normals, semantic: .normal)
    let uvSource = uvs.isEmpty ? nil : texcoordSource(uvs)
    let element = indexElement(indices)

    let baseGeometry = geometry(
      positionSource: vectorSource(positions, semantic: .vertex),
      normalSource: normalSource,
      uvSource: uvSource,
      element: element
    )

    if let materialIndex = primitive["material"] as? Int,
      materials.indices.contains(materialIndex)
    {
      baseGeometry.materials = [try makeMaterial(materials[materialIndex])]
    } else {
      let mat = SCNMaterial()
      mat.lightingModel = .lambert
      mat.diffuse.contents = UIColor.white
      baseGeometry.materials = [mat]
    }

    let node = SCNNode(geometry: baseGeometry)
    node.name = name

    if !bones.isEmpty,
      let jointsAccessor = attributes["JOINTS_0"] as? Int,
      let weightsAccessor = attributes["WEIGHTS_0"] as? Int
    {
      let boneIndices = try boneIndexSource(accessorIndex: jointsAccessor)
      let boneWeights = try boneWeightSource(accessorIndex: weightsAccessor)
      node.skinner = SCNSkinner(
        baseGeometry: baseGeometry,
        bones: bones,
        boneInverseBindTransforms: ibmValues,
        boneWeights: boneWeights,
        boneIndices: boneIndices
      )
      // Keep a reference geometry so morphers still have a base mesh.
      node.geometry = baseGeometry
    }

    let targets = primitive["targets"] as? [[String: Any]] ?? []
    if !targets.isEmpty {
      var morphGeometries: [SCNGeometry] = []
      for target in targets {
        guard let posIndex = target["POSITION"] as? Int else { continue }
        let deltas = try float3Array(accessorIndex: posIndex)
        var morphed = positions
        for i in 0..<min(morphed.count, deltas.count) {
          morphed[i] += deltas[i]
        }

        var targetNormals = normalSource
        if let nIndex = target["NORMAL"] as? Int {
          let nDeltas = try float3Array(accessorIndex: nIndex)
          var morphedNormals = normals
          for i in 0..<min(morphedNormals.count, nDeltas.count) {
            morphedNormals[i] += nDeltas[i]
          }
          targetNormals = vectorSource(morphedNormals, semantic: .normal)
        }

        morphGeometries.append(
          geometry(
            positionSource: vectorSource(morphed, semantic: .vertex),
            normalSource: targetNormals,
            uvSource: uvSource,
            element: element
          )
        )
      }

      if !morphGeometries.isEmpty {
        let morpher = SCNMorpher()
        morpher.targets = morphGeometries
        morpher.unifiesNormals = true
        node.morpher = morpher
        if morphTargetNames.isEmpty, targetNames.count >= morphGeometries.count {
          morphTargetNames = Array(targetNames.prefix(morphGeometries.count))
        }
      }
    }

    return node
  }

  private func geometry(
    positionSource: SCNGeometrySource,
    normalSource: SCNGeometrySource,
    uvSource: SCNGeometrySource?,
    element: SCNGeometryElement
  ) -> SCNGeometry {
    var sources = [positionSource, normalSource]
    if let uvSource {
      sources.append(uvSource)
    }
    return SCNGeometry(sources: sources, elements: [element])
  }

  private func vectorSource(
    _ values: [SIMD3<Float>],
    semantic: SCNGeometrySource.Semantic
  ) -> SCNGeometrySource {
    var data = Data(count: values.count * MemoryLayout<SCNVector3>.stride)
    data.withUnsafeMutableBytes { raw in
      let ptr = raw.bindMemory(to: SCNVector3.self)
      for i in values.indices {
        ptr[i] = SCNVector3(values[i].x, values[i].y, values[i].z)
      }
    }
    return SCNGeometrySource(
      data: data,
      semantic: semantic,
      vectorCount: values.count,
      usesFloatComponents: true,
      componentsPerVector: 3,
      bytesPerComponent: MemoryLayout<Float>.size,
      dataOffset: 0,
      dataStride: MemoryLayout<SCNVector3>.stride
    )
  }

  private func texcoordSource(_ uvs: [SIMD2<Float>]) -> SCNGeometrySource {
    var data = Data(count: uvs.count * MemoryLayout<SIMD2<Float>>.stride)
    data.withUnsafeMutableBytes { raw in
      let ptr = raw.bindMemory(to: SIMD2<Float>.self)
      for i in uvs.indices {
        // glTF UVs are top-left origin; SceneKit expects bottom-left.
        ptr[i] = SIMD2<Float>(uvs[i].x, 1.0 - uvs[i].y)
      }
    }
    return SCNGeometrySource(
      data: data,
      semantic: .texcoord,
      vectorCount: uvs.count,
      usesFloatComponents: true,
      componentsPerVector: 2,
      bytesPerComponent: MemoryLayout<Float>.size,
      dataOffset: 0,
      dataStride: MemoryLayout<SIMD2<Float>>.stride
    )
  }

  private func boneWeightSource(accessorIndex: Int) throws -> SCNGeometrySource {
    let weights = try float4Array(accessorIndex: accessorIndex)
    var data = Data(count: weights.count * MemoryLayout<SIMD4<Float>>.stride)
    data.withUnsafeMutableBytes { raw in
      let ptr = raw.bindMemory(to: SIMD4<Float>.self)
      for i in weights.indices {
        ptr[i] = weights[i]
      }
    }
    return SCNGeometrySource(
      data: data,
      semantic: SCNGeometrySource.Semantic(rawValue: "boneWeights"),
      vectorCount: weights.count,
      usesFloatComponents: true,
      componentsPerVector: 4,
      bytesPerComponent: MemoryLayout<Float>.size,
      dataOffset: 0,
      dataStride: MemoryLayout<SIMD4<Float>>.stride
    )
  }

  private func boneIndexSource(accessorIndex: Int) throws -> SCNGeometrySource {
    let accessors = json["accessors"] as? [[String: Any]] ?? []
    guard accessors.indices.contains(accessorIndex) else {
      throw CeliaGLBError.invalidFile("Bad JOINTS accessor \(accessorIndex)")
    }
    let accessor = accessors[accessorIndex]
    let count = accessor["count"] as? Int ?? 0
    let componentType = accessor["componentType"] as? Int ?? 5123
    let (rawData, _, _) = try accessorBytes(accessorIndex: accessorIndex)

    // SceneKit wants integer bone indices with 4 components per vertex.
    var data = Data(count: count * 4 * MemoryLayout<UInt16>.size)
    data.withUnsafeMutableBytes { destRaw in
      let dest = destRaw.bindMemory(to: UInt16.self)
      rawData.withUnsafeBytes { srcRaw in
        switch componentType {
        case 5121: // UNSIGNED_BYTE
          let src = srcRaw.bindMemory(to: UInt8.self)
          for i in 0..<(count * 4) {
            dest[i] = UInt16(src[i])
          }
        case 5123: // UNSIGNED_SHORT
          let src = srcRaw.bindMemory(to: UInt16.self)
          for i in 0..<(count * 4) {
            dest[i] = UInt16(littleEndian: src[i])
          }
        default:
          break
        }
      }
    }
    return SCNGeometrySource(
      data: data,
      semantic: SCNGeometrySource.Semantic(rawValue: "boneIndices"),
      vectorCount: count,
      usesFloatComponents: false,
      componentsPerVector: 4,
      bytesPerComponent: MemoryLayout<UInt16>.size,
      dataOffset: 0,
      dataStride: MemoryLayout<UInt16>.size * 4
    )
  }

  private func indexElement(_ indices: [UInt32]) -> SCNGeometryElement {
    var data = Data(count: indices.count * MemoryLayout<UInt32>.size)
    data.withUnsafeMutableBytes { raw in
      let ptr = raw.bindMemory(to: UInt32.self)
      for i in indices.indices {
        ptr[i] = indices[i]
      }
    }
    return SCNGeometryElement(
      data: data,
      primitiveType: .triangles,
      primitiveCount: indices.count / 3,
      bytesPerIndex: MemoryLayout<UInt32>.size
    )
  }

  private func makeMaterial(_ def: [String: Any]) throws -> SCNMaterial {
    let mat = SCNMaterial()
    // VRoid albedo is authored for unlit — lit models go black without IBL.
    mat.lightingModel = .constant
    mat.isDoubleSided = def["doubleSided"] as? Bool ?? false

    let pbr = def["pbrMetallicRoughness"] as? [String: Any]
    if let baseColorFactor = pbr?["baseColorFactor"] as? [Double], baseColorFactor.count >= 3 {
      mat.diffuse.contents = UIColor(
        red: CGFloat(baseColorFactor[0]),
        green: CGFloat(baseColorFactor[1]),
        blue: CGFloat(baseColorFactor[2]),
        alpha: CGFloat(baseColorFactor.count > 3 ? baseColorFactor[3] : 1)
      )
    }
    if let texInfo = pbr?["baseColorTexture"] as? [String: Any],
      let texIndex = texInfo["index"] as? Int,
      let image = try loadTextureImage(textureIndex: texIndex)
    {
      mat.diffuse.contents = image
    }

    let alphaMode = def["alphaMode"] as? String ?? "OPAQUE"
    if alphaMode == "BLEND" {
      mat.transparencyMode = .aOne
      mat.writesToDepthBuffer = false
    } else if alphaMode == "MASK" {
      mat.transparencyMode = .aOne
    }
    return mat
  }

  private func loadTextureImage(textureIndex: Int) throws -> UIImage? {
    let textures = json["textures"] as? [[String: Any]] ?? []
    let images = json["images"] as? [[String: Any]] ?? []
    guard textures.indices.contains(textureIndex) else { return nil }
    guard let source = textures[textureIndex]["source"] as? Int,
      images.indices.contains(source)
    else { return nil }
    let imageDef = images[source]
    guard let bufferViewIndex = imageDef["bufferView"] as? Int else { return nil }
    let bytes = try bufferViewData(bufferViewIndex: bufferViewIndex)
    return UIImage(data: bytes)
  }

  private func float3Array(accessorIndex: Int) throws -> [SIMD3<Float>] {
    let (data, count, _) = try accessorBytes(accessorIndex: accessorIndex)
    var values: [SIMD3<Float>] = []
    values.reserveCapacity(count)
    data.withUnsafeBytes { raw in
      let floats = raw.bindMemory(to: Float.self)
      for i in 0..<count {
        let base = i * 3
        values.append(SIMD3(floats[base], floats[base + 1], floats[base + 2]))
      }
    }
    return values
  }

  private func float2Array(accessorIndex: Int) throws -> [SIMD2<Float>] {
    let (data, count, _) = try accessorBytes(accessorIndex: accessorIndex)
    var values: [SIMD2<Float>] = []
    values.reserveCapacity(count)
    data.withUnsafeBytes { raw in
      let floats = raw.bindMemory(to: Float.self)
      for i in 0..<count {
        let base = i * 2
        values.append(SIMD2(floats[base], floats[base + 1]))
      }
    }
    return values
  }

  private func float4Array(accessorIndex: Int) throws -> [SIMD4<Float>] {
    let (data, count, _) = try accessorBytes(accessorIndex: accessorIndex)
    var values: [SIMD4<Float>] = []
    values.reserveCapacity(count)
    data.withUnsafeBytes { raw in
      let floats = raw.bindMemory(to: Float.self)
      for i in 0..<count {
        let base = i * 4
        values.append(
          SIMD4(floats[base], floats[base + 1], floats[base + 2], floats[base + 3])
        )
      }
    }
    return values
  }

  private func float16Array(accessorIndex: Int) throws -> [SCNMatrix4] {
    let (data, count, _) = try accessorBytes(accessorIndex: accessorIndex)
    var values: [SCNMatrix4] = []
    values.reserveCapacity(count)
    data.withUnsafeBytes { raw in
      let floats = raw.bindMemory(to: Float.self)
      for i in 0..<count {
        let b = i * 16
        // glTF MAT4 is column-major; SCNMatrix4 fields are also column-major.
        values.append(
          SCNMatrix4(
            m11: floats[b + 0], m12: floats[b + 1], m13: floats[b + 2], m14: floats[b + 3],
            m21: floats[b + 4], m22: floats[b + 5], m23: floats[b + 6], m24: floats[b + 7],
            m31: floats[b + 8], m32: floats[b + 9], m33: floats[b + 10], m34: floats[b + 11],
            m41: floats[b + 12], m42: floats[b + 13], m43: floats[b + 14], m44: floats[b + 15]
          )
        )
      }
    }
    return values
  }

  private func indexArray(accessorIndex: Int) throws -> [UInt32] {
    let accessors = json["accessors"] as? [[String: Any]] ?? []
    guard accessors.indices.contains(accessorIndex) else {
      throw CeliaGLBError.invalidFile("Bad accessor \(accessorIndex)")
    }
    let accessor = accessors[accessorIndex]
    let count = accessor["count"] as? Int ?? 0
    let componentType = accessor["componentType"] as? Int ?? 5123
    let (data, _, _) = try accessorBytes(accessorIndex: accessorIndex)
    var indices: [UInt32] = []
    indices.reserveCapacity(count)
    data.withUnsafeBytes { raw in
      switch componentType {
      case 5121: // UNSIGNED_BYTE
        let ptr = raw.bindMemory(to: UInt8.self)
        for i in 0..<count { indices.append(UInt32(ptr[i])) }
      case 5123: // UNSIGNED_SHORT
        let ptr = raw.bindMemory(to: UInt16.self)
        for i in 0..<count { indices.append(UInt32(ptr[i].littleEndian)) }
      case 5125: // UNSIGNED_INT
        let ptr = raw.bindMemory(to: UInt32.self)
        for i in 0..<count { indices.append(ptr[i].littleEndian) }
      default:
        break
      }
    }
    return indices
  }

  private func accessorBytes(accessorIndex: Int) throws -> (Data, Int, Int) {
    let accessors = json["accessors"] as? [[String: Any]] ?? []
    guard accessors.indices.contains(accessorIndex) else {
      throw CeliaGLBError.invalidFile("Bad accessor \(accessorIndex)")
    }
    let accessor = accessors[accessorIndex]
    let count = accessor["count"] as? Int ?? 0
    let componentType = accessor["componentType"] as? Int ?? 5126
    let type = accessor["type"] as? String ?? "SCALAR"
    let comps = componentsPerElement(type)
    let bytesPerComponent = bytesForComponentType(componentType)
    let byteOffset = accessor["byteOffset"] as? Int ?? 0
    guard let bufferViewIndex = accessor["bufferView"] as? Int else {
      throw CeliaGLBError.invalidFile("Accessor missing bufferView")
    }
    let tightStride = comps * bytesPerComponent
    if let stride = bufferViewStride(bufferViewIndex: bufferViewIndex),
      stride != tightStride
    {
      throw CeliaGLBError.invalidFile(
        "Interleaved bufferView \(bufferViewIndex) is not supported"
      )
    }

    let viewData = try bufferViewData(bufferViewIndex: bufferViewIndex)
    let length = count * comps * bytesPerComponent
    let slice = viewData.subdata(in: byteOffset..<(byteOffset + length))
    return (slice, count, comps)
  }

  private func bufferViewStride(bufferViewIndex: Int) -> Int? {
    let views = json["bufferViews"] as? [[String: Any]] ?? []
    guard views.indices.contains(bufferViewIndex) else { return nil }
    return views[bufferViewIndex]["byteStride"] as? Int
  }

  private func bufferViewData(bufferViewIndex: Int) throws -> Data {
    let views = json["bufferViews"] as? [[String: Any]] ?? []
    guard views.indices.contains(bufferViewIndex) else {
      throw CeliaGLBError.invalidFile("Bad bufferView \(bufferViewIndex)")
    }
    let view = views[bufferViewIndex]
    let offset = view["byteOffset"] as? Int ?? 0
    let length = view["byteLength"] as? Int ?? 0
    guard offset + length <= bin.count else {
      throw CeliaGLBError.invalidFile("bufferView overruns BIN")
    }
    return bin.subdata(in: offset..<(offset + length))
  }

  private func componentsPerElement(_ type: String) -> Int {
    switch type {
    case "SCALAR": return 1
    case "VEC2": return 2
    case "VEC3": return 3
    case "VEC4": return 4
    case "MAT4": return 16
    default: return 1
    }
  }

  private func bytesForComponentType(_ type: Int) -> Int {
    switch type {
    case 5120, 5121: return 1
    case 5122, 5123: return 2
    case 5125, 5126: return 4
    default: return 4
    }
  }
}

struct CeliaGltfAnimation {
  struct Channel {
    let nodeIndex: Int
    let times: [Float]
    let rotations: [simd_quatf]
  }

  let name: String
  let channels: [Channel]
}

enum CeliaGLBError: LocalizedError {
  case invalidFile(String)

  var errorDescription: String? {
    switch self {
    case .invalidFile(let message):
      return message
    }
  }
}
