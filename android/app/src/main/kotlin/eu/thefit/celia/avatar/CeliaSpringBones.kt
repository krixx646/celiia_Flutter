package eu.thefit.celia.avatar

import android.content.Context
import com.google.android.filament.TransformManager
import com.google.android.filament.gltfio.FilamentAsset
import org.json.JSONObject
import kotlin.math.sqrt

/**
 * Simplified VRM spring-bone sim driven by [celia_spring_bones.json].
 *
 * Verlet chains for secondary joints (hair / bust). Colliders are spherical
 * approximations from the VRM sidecar — enough for visible bounce without a
 * full VRMC_springBone port.
 */
class CeliaSpringBones(
    private val context: Context,
) {
    data class Joint(
        val entity: Int,
        val name: String,
        val hitRadius: Float,
        val stiffness: Float,
        val gravityPower: Float,
        val gravityDir: FloatArray,
        val dragForce: Float,
        var restLocal: FloatArray = FloatArray(16),
        var prevWorld: FloatArray = floatArrayOf(0f, 0f, 0f),
        var currWorld: FloatArray = floatArrayOf(0f, 0f, 0f),
        var restLength: Float = 0.05f,
        var initialized: Boolean = false,
    )

    data class Spring(
        val name: String,
        val joints: List<Joint>,
        val colliderIndices: IntArray,
    )

    data class Collider(
        val entity: Int,
        val offset: FloatArray,
        val radius: Float,
    )

    private var springs: List<Spring> = emptyList()
    private var colliders: List<Collider> = emptyList()
    private var humanoid: Map<String, Int> = emptyMap()
    var enabled: Boolean = true

    fun humanoidEntity(bone: String): Int = humanoid[bone] ?: 0

    fun load(asset: FilamentAsset) {
        springs = emptyList()
        colliders = emptyList()
        humanoid = emptyMap()
        val text = try {
            context.assets.open(SIDECAR).bufferedReader().use { it.readText() }
        } catch (_: Exception) {
            return
        }
        val root = JSONObject(text)
        val human = root.optJSONObject("humanoid") ?: JSONObject()
        val humanMap = HashMap<String, Int>()
        val keys = human.keys()
        while (keys.hasNext()) {
            val key = keys.next()
            val name = human.getJSONObject(key).optString("name")
            if (name.isNullOrEmpty()) continue
            val entity = asset.getFirstEntityByName(name)
            if (entity != 0) humanMap[key] = entity
        }
        humanoid = humanMap

        val colliderJson = root.optJSONArray("colliders") ?: return
        val colliderList = ArrayList<Collider>()
        for (i in 0 until colliderJson.length()) {
            val c = colliderJson.getJSONObject(i)
            val name = c.optString("name")
            val entity = if (name.isNullOrEmpty()) 0 else asset.getFirstEntityByName(name)
            val offsetArr = c.optJSONArray("offset")
            colliderList.add(
                Collider(
                    entity = entity,
                    offset = floatArrayOf(
                        offsetArr?.optDouble(0, 0.0)?.toFloat() ?: 0f,
                        offsetArr?.optDouble(1, 0.0)?.toFloat() ?: 0f,
                        offsetArr?.optDouble(2, 0.0)?.toFloat() ?: 0f,
                    ),
                    radius = c.optDouble("radius", 0.05).toFloat(),
                ),
            )
        }
        colliders = colliderList

        val groupsJson = root.optJSONArray("colliderGroups")
        val springJson = root.optJSONArray("springs") ?: return
        val springList = ArrayList<Spring>()
        for (s in 0 until springJson.length()) {
            val spring = springJson.getJSONObject(s)
            val jointsJson = spring.optJSONArray("joints") ?: continue
            val joints = ArrayList<Joint>()
            for (j in 0 until jointsJson.length()) {
                val joint = jointsJson.getJSONObject(j)
                val name = joint.optString("name")
                if (name.isNullOrEmpty()) continue
                val entity = asset.getFirstEntityByName(name)
                if (entity == 0) continue
                joints.add(
                    Joint(
                        entity = entity,
                        name = name,
                        hitRadius = joint.optDouble("hitRadius", 0.01).toFloat(),
                        stiffness = joint.optDouble("stiffness", 0.5).toFloat(),
                        gravityPower = joint.optDouble("gravityPower", 0.0).toFloat(),
                        gravityDir = run {
                            val g = joint.optJSONArray("gravityDir")
                            floatArrayOf(
                                g?.optDouble(0, 0.0)?.toFloat() ?: 0f,
                                g?.optDouble(1, -1.0)?.toFloat() ?: -1f,
                                g?.optDouble(2, 0.0)?.toFloat() ?: 0f,
                            )
                        },
                        dragForce = joint.optDouble("dragForce", 0.4).toFloat(),
                    ),
                )
            }
            if (joints.size < 2) continue
            val groupIdx = spring.optJSONArray("colliderGroups")
            val colliderIndices = ArrayList<Int>()
            if (groupIdx != null && groupsJson != null) {
                for (g in 0 until groupIdx.length()) {
                    val gi = groupIdx.optInt(g, -1)
                    if (gi < 0 || gi >= groupsJson.length()) continue
                    val group = groupsJson.getJSONObject(gi)
                    val cols = group.optJSONArray("colliders") ?: continue
                    for (ci in 0 until cols.length()) {
                        colliderIndices.add(cols.optInt(ci))
                    }
                }
            }
            springList.add(
                Spring(
                    name = spring.optString("name", "spring"),
                    joints = joints,
                    colliderIndices = colliderIndices.toIntArray(),
                ),
            )
        }
        springs = springList
    }

    fun resetRestPose(tm: TransformManager) {
        for (spring in springs) {
            for (joint in spring.joints) {
                val inst = tm.getInstance(joint.entity)
                if (inst == 0) continue
                val local = FloatArray(16)
                tm.getTransform(inst, local)
                joint.restLocal = local.copyOf()
                val world = FloatArray(16)
                tm.getWorldTransform(inst, world)
                joint.currWorld = floatArrayOf(world[12], world[13], world[14])
                joint.prevWorld = joint.currWorld.copyOf()
                joint.initialized = true
            }
            for (i in 1 until spring.joints.size) {
                val a = spring.joints[i - 1].currWorld
                val b = spring.joints[i].currWorld
                val dx = b[0] - a[0]
                val dy = b[1] - a[1]
                val dz = b[2] - a[2]
                spring.joints[i].restLength = sqrt(dx * dx + dy * dy + dz * dz).coerceAtLeast(0.001f)
            }
        }
    }

    /** Advance springs. [dt] in seconds. */
    fun update(tm: TransformManager, dt: Float) {
        if (!enabled || springs.isEmpty()) return
        val clampedDt = dt.coerceIn(1f / 120f, 1f / 20f)

        val colliderWorld = Array(colliders.size) { FloatArray(3) }
        for (i in colliders.indices) {
            val col = colliders[i]
            if (col.entity == 0) continue
            val inst = tm.getInstance(col.entity)
            if (inst == 0) continue
            val world = FloatArray(16)
            tm.getWorldTransform(inst, world)
            // offset in local space → approximate as world translation add.
            colliderWorld[i][0] = world[12] + col.offset[0]
            colliderWorld[i][1] = world[13] + col.offset[1]
            colliderWorld[i][2] = world[14] + col.offset[2]
        }

        for (spring in springs) {
            if (spring.joints.isEmpty()) continue
            // Root of chain follows the skeleton.
            val root = spring.joints[0]
            val rootInst = tm.getInstance(root.entity)
            if (rootInst == 0) continue
            val rootWorld = FloatArray(16)
            tm.getWorldTransform(rootInst, rootWorld)
            root.currWorld[0] = rootWorld[12]
            root.currWorld[1] = rootWorld[13]
            root.currWorld[2] = rootWorld[14]
            root.prevWorld = root.currWorld.copyOf()

            for (i in 1 until spring.joints.size) {
                val joint = spring.joints[i]
                if (!joint.initialized) continue
                val parent = spring.joints[i - 1]
                val inertiaX = joint.currWorld[0] - joint.prevWorld[0]
                val inertiaY = joint.currWorld[1] - joint.prevWorld[1]
                val inertiaZ = joint.currWorld[2] - joint.prevWorld[2]
                val drag = (1f - joint.dragForce).coerceIn(0.05f, 0.95f)
                var nextX = joint.currWorld[0] + inertiaX * drag
                var nextY = joint.currWorld[1] + inertiaY * drag
                var nextZ = joint.currWorld[2] + inertiaZ * drag
                nextX += joint.gravityDir[0] * joint.gravityPower * clampedDt
                nextY += joint.gravityDir[1] * joint.gravityPower * clampedDt
                nextZ += joint.gravityDir[2] * joint.gravityPower * clampedDt

                // Stiffness toward rest length from parent.
                var dx = nextX - parent.currWorld[0]
                var dy = nextY - parent.currWorld[1]
                var dz = nextZ - parent.currWorld[2]
                var len = sqrt(dx * dx + dy * dy + dz * dz).coerceAtLeast(1e-5f)
                val target = joint.restLength
                val stiff = joint.stiffness.coerceIn(0.05f, 1f)
                val corrected = len + (target - len) * stiff
                dx = dx / len * corrected
                dy = dy / len * corrected
                dz = dz / len * corrected
                nextX = parent.currWorld[0] + dx
                nextY = parent.currWorld[1] + dy
                nextZ = parent.currWorld[2] + dz

                // Sphere colliders.
                for (ci in spring.colliderIndices) {
                    if (ci !in colliders.indices) continue
                    val col = colliders[ci]
                    val cw = colliderWorld[ci]
                    if (col.entity == 0) continue
                    val cx = nextX - cw[0]
                    val cy = nextY - cw[1]
                    val cz = nextZ - cw[2]
                    val dist = sqrt(cx * cx + cy * cy + cz * cz)
                    val minDist = col.radius + joint.hitRadius
                    if (dist < minDist && dist > 1e-5f) {
                        val push = (minDist - dist) / dist
                        nextX += cx * push
                        nextY += cy * push
                        nextZ += cz * push
                        // Re-constrain length after collision.
                        dx = nextX - parent.currWorld[0]
                        dy = nextY - parent.currWorld[1]
                        dz = nextZ - parent.currWorld[2]
                        len = sqrt(dx * dx + dy * dy + dz * dz).coerceAtLeast(1e-5f)
                        nextX = parent.currWorld[0] + dx / len * target
                        nextY = parent.currWorld[1] + dy / len * target
                        nextZ = parent.currWorld[2] + dz / len * target
                    }
                }

                joint.prevWorld = joint.currWorld.copyOf()
                joint.currWorld[0] = nextX
                joint.currWorld[1] = nextY
                joint.currWorld[2] = nextZ

                // Write a translation-only local tweak on top of rest pose so we
                // do not fight Filament's parent chain too hard.
                val inst = tm.getInstance(joint.entity)
                if (inst == 0) continue
                val local = joint.restLocal.copyOf()
                // Approximate: offset local translation toward the simulated tip.
                val parentWorld = FloatArray(16)
                tm.getWorldTransform(tm.getInstance(parent.entity), parentWorld)
                // Keep rest rotation; nudge local Y/Z slightly from delta.
                val worldDx = nextX - (parentWorld[12] + joint.restLocal[12])
                val worldDy = nextY - (parentWorld[13] + joint.restLocal[13])
                val worldDz = nextZ - (parentWorld[14] + joint.restLocal[14])
                local[12] = joint.restLocal[12] + worldDx * 0.15f
                local[13] = joint.restLocal[13] + worldDy * 0.15f
                local[14] = joint.restLocal[14] + worldDz * 0.15f
                tm.setTransform(inst, local)
            }
        }
    }

    companion object {
        private const val SIDECAR = "avatars/celia_spring_bones.json"
    }
}
