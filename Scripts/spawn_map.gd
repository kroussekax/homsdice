extends Node3D

func _ready() -> void:
	GameManager.player.global_position = $Spawn.global_position

func _process(delta: float) -> void:
	pass
