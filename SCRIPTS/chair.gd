extends Node3D

@export var door : Node3D
@onready var sound = $AudioStreamPlayer3D
@onready var footstep_sound = $AudioStreamPlayer3D2
@onready var end = $AudioStreamPlayer3D3
@export var is_cursed: bool = false

#1 hr 30 min p jo commit krni h usme likhna h (sound adds ,flicker light or jo m ab aake krunga)
var used : bool = false

func _ready() -> void:
	pass # Replace with function body.

func interact() -> void:
	if not is_cursed or used:
		return
	used = true
	
	var player = get_tree().current_scene.find_child("player" , true , false)
	player.set_physics_process(false)
	
	var sit_tween := create_tween()
	sit_tween.tween_property(player , "global_position" , global_position + Vector3(0,1,0.4) , 0.5)
	
	if sound:
		sound.play()
	
	await get_tree().create_timer(4.0).timeout
	if door and door.has_method("interact"):
		door.interact()
	
	await get_tree().create_timer(5.0).timeout
	if footstep_sound:
		footstep_sound.play()
	
	await get_tree().create_timer(6.0).timeout
	if sound:
		sound.pitch_scale = 1.4
	
	await get_tree().create_timer(5.0).timeout
	if door and door.has_method("interact"):
		door.interact()
	if sound:
		sound.stop()
	if end:
		end.play()
	
	
	player.set_physics_process(true)
