extends Area3D

@export var packedscene : PackedScene

func _ready() -> void:
	pass # Replace with function body.


func _on_body_entered(body: Node3D) -> void:
	if body.name == "player":
		get_tree().change_scene_to_packed.call_deferred(packedscene)
