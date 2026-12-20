# projectile.gd
class_name Projectile
extends Node3D

@export var speed := 10.0
@export var max_distance := 100.0   # despawn after traveling this far
@export var lifetime := 5.0         # despawn after this many seconds
@export_flags_3d_physics var hit_mask := 1
@export var hit_effect: PackedScene # optional particle burst

var direction := Vector3.FORWARD
var shooter: CollisionObject3D      # ignored by the hit check

var _distance_traveled := 0.0
var _age := 0.0


func _physics_process(delta: float) -> void:
	var step := direction * speed * delta
	var from := global_position
	var to := from + step

	# Raycast from last position to the next one, so fast bullets can't skip through thin walls
	var query := PhysicsRayQueryParameters3D.create(from, to, hit_mask)
	if shooter:
		query.exclude = [shooter.get_rid()]
	var hit := get_world_3d().direct_space_state.intersect_ray(query)

	if hit:
		global_position = hit.position
		_on_hit(hit)
		return

	global_position = to
	_distance_traveled += step.length()
	_age += delta

	if _distance_traveled >= max_distance or _age >= lifetime:
		queue_free()


func _on_hit(hit: Dictionary) -> void:
	var collider: Object = hit.collider
	if collider.has_method("take_damage"):
		collider.take_damage(10)

	if hit_effect:
		var fx: Node3D = hit_effect.instantiate()
		get_tree().current_scene.add_child(fx)
		fx.global_position = hit.position
		# Make the effect face away from the surface
		if not hit.normal.is_equal_approx(Vector3.UP) and not hit.normal.is_equal_approx(Vector3.DOWN):
			fx.look_at(hit.position + hit.normal, Vector3.UP)

	queue_free()
