extends Node

var player: CharacterBody3D

var maps: Dictionary = {
	"Spawn Map": "res://Maps/Spawn Map.tscn",
	"New Map": "res://Maps/New Map.tscn",
}

func change_level(level_name):
	var path: String = maps.get(level_name, "")

	if path.is_empty():
		return

	get_tree().change_scene_to_file(path)

func _ready() -> void:
	pass


func _process(_delta: float) -> void:
	pass
