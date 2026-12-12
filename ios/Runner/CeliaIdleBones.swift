import Foundation
import SceneKit
import simd

/// Plays embedded glTF rotation clips. Idle loops. While speaking, the talk
/// clip with less time on screen plays next, so the two stay an even mix.
final class CeliaIdleBones {
  private struct Channel {
    let node: SCNNode
    let times: [Float]
    let rotations: [simd_quatf]
  }

  private struct Clip {
    let name: String
    let channels: [Channel]
    let duration: Float
  }

  private var clips: [Clip] = []
  private var active = 0
  private var time: Float = 0
  private var speaking = false
  private var talkPlayed: [Int: Float] = [:]

  func load(asset: CeliaGLBAsset, boneNodesByIndex: [Int: SCNNode]) {
    clips = []
    talkPlayed = [:]
    time = 0
    speaking = false
    for anim in asset.animations {
      var built: [Channel] = []
      var duration: Float = 0
      for channel in anim.channels {
        guard
          let node = boneNodesByIndex[channel.nodeIndex],
          channel.times.count >= 2,
          channel.rotations.count == channel.times.count
        else { continue }
        built.append(
          Channel(node: node, times: channel.times, rotations: channel.rotations)
        )
        if let last = channel.times.last {
          duration = max(duration, last)
        }
      }
      if !built.isEmpty, duration > 0 {
        clips.append(Clip(name: anim.name, channels: built, duration: duration))
      }
    }
    active = idleIndex ?? 0
  }

  func setSpeaking(_ value: Bool) {
    let was = speaking
    speaking = value
    if value, !was {
      pickTalk()
    } else if !value, was {
      pickIdle()
    }
  }

  func update(dt: Float) {
    guard clips.indices.contains(active) else { return }
    time += dt
    if speaking, talkIndices.contains(active) {
      talkPlayed[active] = (talkPlayed[active] ?? 0) + dt
    }
    if speaking, time >= clips[active].duration {
      pickTalk()
    } else if !speaking {
      let duration = clips[active].duration
      time = time.truncatingRemainder(dividingBy: duration)
    }
    let clip = clips[active]
    let sampleTime = min(time, clip.duration)
    for channel in clip.channels {
      let q = Self.sample(times: channel.times, rotations: channel.rotations, at: sampleTime)
      channel.node.orientation = SCNVector4(q.vector.x, q.vector.y, q.vector.z, q.vector.w)
    }
  }

  private var idleIndex: Int? {
    clips.firstIndex { $0.name.lowercased() == "idle" }
  }

  private var talkIndices: [Int] {
    clips.indices.filter { clips[$0].name.lowercased().hasPrefix("talk") }
  }

  private func pickTalk() {
    let options = talkIndices
    guard !options.isEmpty else { return }
    var best = Float.greatestFiniteMagnitude
    var tied: [Int] = []
    for index in options {
      let played = talkPlayed[index] ?? 0
      if played < best - 0.05 {
        best = played
        tied = [index]
      } else if abs(played - best) <= 0.05 {
        tied.append(index)
      }
    }
    let pool = tied.count > 1 && tied.contains(active)
      ? tied.filter { $0 != active }
      : tied
    guard let choice = pool.randomElement() else { return }
    active = choice
    time = 0
  }

  private func pickIdle() {
    guard let index = idleIndex else { return }
    active = index
    time = 0
  }

  private static func sample(
    times: [Float],
    rotations: [simd_quatf],
    at t: Float
  ) -> simd_quatf {
    if t <= times[0] { return rotations[0] }
    if t >= times[times.count - 1] { return rotations[rotations.count - 1] }
    var i = 0
    while i + 1 < times.count && times[i + 1] < t {
      i += 1
    }
    let t0 = times[i]
    let t1 = times[i + 1]
    let u = (t - t0) / max(t1 - t0, 1e-5)
    var a = rotations[i]
    var b = rotations[i + 1]
    if simd_dot(a.vector, b.vector) < 0 {
      b = simd_quatf(ix: -b.vector.x, iy: -b.vector.y, iz: -b.vector.z, r: -b.vector.w)
    }
    return simd_slerp(a, b, u)
  }
}
