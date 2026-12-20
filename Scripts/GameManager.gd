extends Node

var player: CharacterBody3D

var maps: Array[Node3D]

func change_level(level_name):
	var new_level: PackedScene

	for node in maps:
		if node.name == level_name:
			new_level = load(node.get_path())
			break

	if new_level == null:
		return

	get_tree().change_scene_to_file(new_level.get_path())

	player.global_position = new_level.get_node("Spawn").global_position

func _ready() -> void:
	pass


func _process(_delta: float) -> void:
	pass
