# shooter.gd
extends Marker3D

@export var projectile_scene: PackedScene
@export var fire_rate := 0.15  # seconds between shots
@export var owner_body: CollisionObject3D  # your player, so you don't shoot yourself

@export var bullets_per_shot := 3
@export var spread_degrees := 5.0  # 0 = perfectly straight

@export var audio_player: AudioStreamPlayer3D
@export var fingerblood: AudioStream

@export var biggybog: Node3D

var _cooldown := 0.0


func _process(delta: float) -> void:
	_cooldown -= delta
	if Input.is_action_just_pressed("shoot") and _cooldown <= 0.0:
		shoot()
		_cooldown = fire_rate


func shoot() -> void:
	if biggybog.visible:
		for i in bullets_per_shot:
			var p: Projectile = projectile_scene.instantiate()
			get_tree().current_scene.add_child(p)
			p.global_transform = global_transform

			audio_player.stream = fingerblood
			audio_player.play()

			# Rotate the forward direction randomly inside a cone
			var dir := -global_transform.basis.z
			var spread := deg_to_rad(spread_degrees)
			dir = dir.rotated(global_transform.basis.x, randf_range(-spread, spread))
			dir = dir.rotated(global_transform.basis.y, randf_range(-spread, spread))

			p.direction = dir.normalized()
			p.shooter = owner_body
