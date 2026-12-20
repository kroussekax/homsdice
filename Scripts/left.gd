extends Node3D

@export var eyeball: Node3D
@export var eyecam: Camera3D

var is_rotating: bool = true

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if is_rotating: eyeball.rotate(Vector3(1, 1, -0.5).normalized(), 3 * delta)
