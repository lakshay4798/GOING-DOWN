extends Node3D

@export var door : Node3D
@onready var sound = $AudioStreamPlayer3D
@onready var footstep_sound = $AudioStreamPlayer3D2
@onready var end = $AudioStreamPlayer3D3
@export var is_cursed: bool = false
@onready var alertmessage = $Label3D
@onready var scary = $scarylaugh

var used : bool = false

func _ready() -> void:
	pass # Replace with function body.

func interact() -> void:
	if not is_cursed or used:
		return
	used = true
	
	var player = get_tree().current_scene.find_child("player" , true , false)
	player.set_physics_process(false)
	alertmessage.visible = true
	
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
	if scary:
		scary.play()
	
	await get_tree().create_timer(5.0).timeout
	if door and door.has_method("interact"):
		door.interact()
	if sound:
		sound.stop()
	
	alertmessage.visible = false
	
	
	player.set_physics_process(true)
