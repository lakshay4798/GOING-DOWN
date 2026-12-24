
extends Area3D


func _ready() -> void:
	pass # Replace with function body.



func _on_body_entered(body: Node3D) -> void:
	if body is CharacterBody3D:
		get_tree().reload_current_scene.call_deferred()
