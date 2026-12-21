extends Area3D

@export var packedscene : PackedScene
@export var fade_duration: float = 1.0

var is_transitioning : bool = false

func _ready() -> void:
	pass


func _on_body_entered(body: Node3D) -> void:
	if body.name == "player" and not is_transitioning:
		is_transitioning = true
		set_physics_process(false)
		
		if body.has_node("CanvasLayer/faderect"):
			var faderect: ColorRect  = body.get_node("CanvasLayer/faderect")
			var tween := create_tween()
			tween.tween_property(faderect, "color:a", 1.0 , fade_duration)
			await tween.finished
		
		get_tree().change_scene_to_packed.call_deferred(packedscene)
