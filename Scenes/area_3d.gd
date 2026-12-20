extends Area3D

var is_player_in: bool = false

func _ready() -> void:
	monitoring = true

func _process(_delta: float) -> void:
	is_player_in = get_overlapping_bodies().any(
		func(body): return body.is_in_group("Player")
	)

	if Input.is_action_just_pressed("interact") and is_player_in:
		GameManager.change_level(get_parent().destination)
