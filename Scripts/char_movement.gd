extends CharacterBody3D

@export var camera_node: Camera3D
@export var out_hand_node: Node3D
@export var in_hand_node: Node3D

@export var normal_speed = 5.0
@export var run_speed = 8.0
@export var move_speed = normal_speed
@export var jump_velocity = 4.5
@export var gravity = 9.8

@export var mouse_sensitivity = 0.002
@export var camera_pitch_limit = 0.8

@export_group("headbob")
@export var headbob_freq: float = 2.0
@export var headbob_amplitude: float = 0.1
var headbob_time: float = 0.0

var camera_start_position: Vector3
var in_hand_start_position: Vector3

# USER

func headbob(time) -> Vector3:
	var headbob_position = Vector3.ZERO
	headbob_position.x = sin(time * headbob_freq / 2) * headbob_amplitude
	headbob_position.y = sin(time * headbob_freq) * headbob_amplitude
	return headbob_position

# GD

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x * mouse_sensitivity)
		var change = event.relative.y * mouse_sensitivity
		camera_node.rotation.x = clamp(camera_node.rotation.x - change, -camera_pitch_limit, camera_pitch_limit)
	pass

func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	camera_start_position = camera_node.position
	in_hand_start_position = in_hand_node.position

	GameManager.player = self

func _process(delta: float) -> void:
	headbob_time += delta * velocity.length() * float(is_on_floor())
	camera_node.position = camera_start_position + headbob(headbob_time)

	if in_hand_node.visible:
		in_hand_node.position = in_hand_start_position + headbob(headbob_time)

	if Input.is_action_just_pressed("lock_cam"):
		out_hand_node.visible = !out_hand_node.visible
		in_hand_node.visible = !in_hand_node.visible

	pass

func _physics_process(delta: float) -> void:

	if !is_on_floor():
		velocity.y -= gravity * delta

	if Input.is_action_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity

	var input_dir = Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	var direction = (transform.basis * Vector3(-input_dir.x, 0, -input_dir.y)).normalized()

	var is_running = Input.is_action_pressed("run")
	move_speed = run_speed if is_running else normal_speed


	if direction:
		velocity.x = direction.x * -move_speed
		velocity.z = direction.z * -move_speed
	else:
		velocity.x = move_toward(velocity.x, 0, move_speed)
		velocity.z = move_toward(velocity.z, 0, move_speed)

	move_and_slide()


	pass
