extends Node3D
class_name Weapon

@export var fire_rate: float = 0.15
var next_fire: float = 0.0

@export var bullet_count: int = 20
@export var ammunition_count: int = 120

var initial_bullet_count: int
var initial_ammunition_count: int

@export var reload_delay: float = 1.0
var is_reload_loading: bool = false

@export var audio_player: AudioStreamPlayer3D
@export var shoot_sound: AudioStream
@export var reload_sound: AudioStream

@export_group("Animations")
@export var anim_player: AnimationPlayer
@export var hands_anim_player: AnimationPlayer
@export var combined_anim_player: AnimationPlayer
@export var idle_anim: String = "Idle"
@export var reload_half_anim: String = "Reload_half"
@export var reload_full_anim: String = "Reload_full"

@export var shake_intensity := 0.04
@export var shake_duration := 0.08

var original_position: Vector3
var shake_time := 0.0

# USER

func fire() -> void:
	if bullet_count <= 0:
		return

	shake_time = shake_duration
	bullet_count -= 1

	audio_player.stream = shoot_sound
	audio_player.play()

func can_reload() -> bool:
	return ammunition_count > 0 and bullet_count < initial_bullet_count and not is_reload_loading

func reload() -> void:
	is_reload_loading = true

	print("reloading....... jiga jiga jiga jiga")
	audio_player.stream = reload_sound
	audio_player.play()

	if bullet_count > 0:
		anim_player.play(reload_half_anim)
		hands_anim_player.play(reload_half_anim)
	else:
		anim_player.play(reload_full_anim)
		hands_anim_player.play(reload_full_anim)

	await anim_player.animation_finished

	print("ding ding reloading done")
	refill_ammunition()
	is_reload_loading = false

	pass

func refill_ammunition() -> void:
	if ammunition_count >= bullet_count:
		ammunition_count -= initial_bullet_count -  bullet_count;
		bullet_count = initial_bullet_count;
	else:
		bullet_count = ammunition_count;
		ammunition_count = 0;
	pass


# GD

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("reload") and can_reload():
		reload();

func _ready() -> void:
	initial_bullet_count= bullet_count
	initial_ammunition_count = ammunition_count

	anim_player.play("Draw")
	hands_anim_player.play("Draw")

	original_position = position
	pass

func _process(delta: float) -> void:
	next_fire += delta

	if shake_time > 0.0:
		shake_time -= delta

		position = original_position + Vector3(
            randf_range(-shake_intensity, shake_intensity),
            randf_range(-shake_intensity, shake_intensity),
            randf_range(-shake_intensity, shake_intensity)
        )
	else:
		position = original_position

	if Input.is_action_pressed("shoot") and next_fire >= fire_rate and not is_reload_loading:
		next_fire = 0.0
		fire()
