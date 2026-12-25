extends Area3D

@export var start_position = Vector3()
@export var door4 : Node3D
@export var chair : Node3D
@export var chair_loop2_position : Vector3
@export var chair_loop3_position : Vector3
@export var bedroom_light = Light3D
@export var door3_area: Area3D
@export var door3_music1: AudioStreamPlayer3D
@export var door3_music2: AudioStreamPlayer3D
@export var hourhand : MeshInstance3D
@export var minnutehand : MeshInstance3D


var loop_count: int = 1
@warning_ignore("shadowed_variable_base_class")
var is_processing :bool = false

func _ready() -> void:
	print("loop 1 started")
	if door3_area == null:
		push_error("door 3 area is not assigned!")
		return
	if not door3_area.body_entered.is_connected(_on_knockingsound_body_entered):
		door3_area.body_entered.connect(_on_knockingsound_body_entered)
	print("door 3 signal connected")
	

func _on_body_entered(body: Node3D) -> void:
	#if body is CharacterBody3D:
		#get_tree().reload_current_scene.call_deferred()
	if not body is CharacterBody3D:
		return
	if is_processing:
		return
	is_processing = true
	if loop_count < 3:
		loop_count += 1
	print("current loop: " , loop_count)

	if loop_count == 3:
		door4.set("allow_e" , true)
		print("door 4 unlocked")
		
	if loop_count == 2:
		chair.global_position = chair_loop2_position
		hourhand.rotation_degrees = Vector3(0,0,200)
		#minnutehand.rotation_degrees = Vector3(0,0,0)
	if loop_count ==3:
		chair.global_position = chair_loop3_position
		hourhand.rotation_degrees = Vector3(0,0,20)
	#if loop_count == 2:
		#bedroom_light.light_energy = 0.2
		#print("Bedroom light dimmed")
	#if loop_count == 3:
		#bedroom_light.light_energy = 0.0
		#print("Bedroom light switched off")
		
	
	var player = body as CharacterBody3D
	player.global_position = start_position
	player.velocity = Vector3.ZERO
	
	await  get_tree().create_timer(1.0).timeout
	is_processing = false

func _on_knockingsound_body_entered(body:Node3D) -> void:
	print("DOOR 3 AREA ENTERED")
	if not body is CharacterBody3D:
		print("Player group not detected")
		return
	
	door3_music1.stop()
	door3_music2.stop()
	
	match loop_count:
		1:
			door3_music1.play()
			print("music1")
		2:
			door3_music2.play()
			print("music 2")
		3:
			pass
