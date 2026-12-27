extends Area3D

@export var packedscene : PackedScene
@export var fade_duration: float = 1.0
@export var floor10 : bool = false


var is_transitioning : bool = false

func _ready() -> void:
	pass


func _on_body_entered(body: Node3D) -> void:
	#if floor10:
		#floor10 = true
		#print("floor10")
		#if body.name == "player" and not is_transitioning:
			#print("floor10 body")
			#is_transitioning = true
			#set_physics_process(false)
			#print("wait for 4 secind")
			#await get_tree().create_timer(4.0).timeout
			#print("timer completed now fade start")
			#
			#if body.has_node("CanvasLayer/faderect"):
				#var faderect: ColorRect  = body.get_node("CanvasLayer/faderect")
				#var tween := create_tween()
				#tween.tween_property(faderect, "color:a", 1.0 , fade_duration)
				#await tween.finished
		#get_tree().change_scene_to_packed.call_deferred(packedscene)
		
	if body.name == "player" and not is_transitioning:
		print("notrmal body")
		is_transitioning = true
		set_physics_process(false)
		
		if floor10:
			await get_tree().create_timer(2.5).timeout
		
		if body.has_node("CanvasLayer/faderect"):
			var faderect: ColorRect  = body.get_node("CanvasLayer/faderect")
			var tween := create_tween()
			tween.tween_property(faderect, "color:a", 1.0 , fade_duration)
			await tween.finished
		
		get_tree().change_scene_to_packed.call_deferred(packedscene)
