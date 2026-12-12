import Foundation
import SceneKit

/// Simplified VRM spring-bone sim driven by `celia_spring_bones.json`.
final class CeliaSpringBones {
  struct Joint {
    let node: SCNNode
    let hitRadius: Float
    let stiffness: Float
    let gravityPower: Float
    let gravityDir: SIMD3<Float>
    let dragForce: Float
    var restPosition: SCNVector3
    var prevWorld: SIMD3<Float>
    var currWorld: SIMD3<Float>
    var restLength: Float
    var initialized: Bool
  }

  struct Spring {
    let name: String
    var joints: [Joint]
    let colliderIndices: [Int]
  }

  struct Collider {
    let node: SCNNode?
    let offset: SIMD3<Float>
    let radius: Float
  }

  private(set) var springs: [Spring] = []
  private(set) var colliders: [Collider] = []
  private(set) var humanoid: [String: SCNNode] = [:]
  var enabled = true

  func load(boneNodes: [String: SCNNode]) {
    springs = []
    colliders = []
    humanoid = [:]
    guard
      let url = Bundle.main.url(forResource: "celia_spring_bones", withExtension: "json"),
      let data = try? Data(contentsOf: url),
      let root = try? JSONSerialization.jsonObject(with: data) as? [String: Any]
    else {
      return
    }

    if let human = root["humanoid"] as? [String: Any] {
      for (key, value) in human {
        guard
          let dict = value as? [String: Any],
          let name = dict["name"] as? String,
          let node = boneNodes[name]
        else { continue }
        humanoid[key] = node
      }
    }

    let colliderDefs = root["colliders"] as? [[String: Any]] ?? []
    colliders = colliderDefs.map { def in
      let name = def["name"] as? String
      let offset = Self.vec3(def["offset"])
      let radius = Float(def["radius"] as? Double ?? 0.05)
      return Collider(node: name.flatMap { boneNodes[$0] }, offset: offset, radius: radius)
    }

    let groups = root["colliderGroups"] as? [[String: Any]] ?? []
    let springDefs = root["springs"] as? [[String: Any]] ?? []
    var built: [Spring] = []
    for def in springDefs {
      let jointDefs = def["joints"] as? [[String: Any]] ?? []
      var joints: [Joint] = []
      for joint in jointDefs {
        guard
          let name = joint["name"] as? String,
          let node = boneNodes[name]
        else { continue }
        let g = Self.vec3(joint["gravityDir"], default: SIMD3(0, -1, 0))
        joints.append(
          Joint(
            node: node,
            hitRadius: Float(joint["hitRadius"] as? Double ?? 0.01),
            stiffness: Float(joint["stiffness"] as? Double ?? 0.5),
            gravityPower: Float(joint["gravityPower"] as? Double ?? 0),
            gravityDir: g,
            dragForce: Float(joint["dragForce"] as? Double ?? 0.4),
            restPosition: node.position,
            prevWorld: SIMD3(node.worldPosition),
            currWorld: SIMD3(node.worldPosition),
            restLength: 0.05,
            initialized: true
          )
        )
      }
      guard joints.count >= 2 else { continue }
      for i in 1..<joints.count {
        let delta = joints[i].currWorld - joints[i - 1].currWorld
        joints[i].restLength = max(length(delta), 0.001)
      }
      var colliderIndices: [Int] = []
      if let groupIdx = def["colliderGroups"] as? [Int] {
        for gi in groupIdx where groups.indices.contains(gi) {
          let cols = groups[gi]["colliders"] as? [Int] ?? []
          colliderIndices.append(contentsOf: cols)
        }
      }
      built.append(
        Spring(
          name: def["name"] as? String ?? "spring",
          joints: joints,
          colliderIndices: colliderIndices
        )
      )
    }
    springs = built
  }

  func resetRestPose() {
    for s in springs.indices {
      for j in springs[s].joints.indices {
        let node = springs[s].joints[j].node
        springs[s].joints[j].restPosition = node.position
        let world = SIMD3<Float>(node.worldPosition)
        springs[s].joints[j].currWorld = world
        springs[s].joints[j].prevWorld = world
      }
      for j in 1..<springs[s].joints.count {
        let delta = springs[s].joints[j].currWorld - springs[s].joints[j - 1].currWorld
        springs[s].joints[j].restLength = max(length(delta), 0.001)
      }
    }
  }

  func update(dt: Float) {
    guard enabled, !springs.isEmpty else { return }
    let clampedDt = min(max(dt, 1 / 120), 1 / 20)

    let colliderWorld: [SIMD3<Float>] = colliders.map { col in
      guard let node = col.node else { return .zero }
      return SIMD3<Float>(node.worldPosition) + col.offset
    }

    for s in springs.indices {
      if springs[s].joints.isEmpty { continue }
      let rootNode = springs[s].joints[0].node
      let rootWorld = SIMD3<Float>(rootNode.worldPosition)
      springs[s].joints[0].currWorld = rootWorld
      springs[s].joints[0].prevWorld = rootWorld

      for i in 1..<springs[s].joints.count {
        let parent = springs[s].joints[i - 1]
        var joint = springs[s].joints[i]
        let drag = min(max(1 - joint.dragForce, 0.05), 0.95)
        let inertia = (joint.currWorld - joint.prevWorld) * drag
        var next = joint.currWorld + inertia
        next += joint.gravityDir * joint.gravityPower * clampedDt

        var delta = next - parent.currWorld
        var len = max(length(delta), 1e-5)
        let target = joint.restLength
        let stiff = min(max(joint.stiffness, 0.05), 1)
        let corrected = len + (target - len) * stiff
        delta = delta / len * corrected
        next = parent.currWorld + delta

        for ci in springs[s].colliderIndices where colliders.indices.contains(ci) {
          let col = colliders[ci]
          guard col.node != nil else { continue }
          let cw = colliderWorld[ci]
          let toPoint = next - cw
          let dist = length(toPoint)
          let minDist = col.radius + joint.hitRadius
          if dist < minDist && dist > 1e-5 {
            next += toPoint / dist * (minDist - dist)
            delta = next - parent.currWorld
            len = max(length(delta), 1e-5)
            next = parent.currWorld + delta / len * target
          }
        }

        joint.prevWorld = joint.currWorld
        joint.currWorld = next

        // Small local translation nudge from rest toward the simulated tip.
        let rest = joint.restPosition
        let worldDelta = next - parent.currWorld
        joint.node.position = SCNVector3(
          rest.x + worldDelta.x * 0.12,
          rest.y + worldDelta.y * 0.12,
          rest.z + worldDelta.z * 0.12
        )
        springs[s].joints[i] = joint
      }
    }
  }

  private static func vec3(_ value: Any?, default def: SIMD3<Float> = .zero) -> SIMD3<Float> {
    guard let arr = value as? [Double], arr.count >= 3 else { return def }
    return SIMD3(Float(arr[0]), Float(arr[1]), Float(arr[2]))
  }
}

private extension SIMD3 where Scalar == Float {
  init(_ v: SCNVector3) {
    self.init(v.x, v.y, v.z)
  }
}
