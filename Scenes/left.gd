extends Node3D

@export var eyeball: Node3D
@export var eyecam: Camera3D
@export var anim_player: AnimationPlayer

var is_rotating: bool = true

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if is_rotating: eyeball.rotate(Vector3(1, 1, -0.5).normalized(), 3 * delta)

	if Input.is_action_just_pressed("eyelock"):
		is_rotating = false
		eyelock()

	if Input.is_action_just_released("eyelock"):
		eyecam.current = not eyecam.current
		is_rotating = true


func eyelock():
	eyecam.current = not eyecam.current

	anim_player.play("eyelock")

	await anim_player.animation_finished
