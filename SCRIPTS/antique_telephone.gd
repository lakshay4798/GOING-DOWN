extends Node3D

@onready var label = $Label3D
@onready var ring = $ring

var player_near := false
var answered := false

func _ready() -> void:
	label.visible = false
	await get_tree().create_timer(10.0).timeout
	if not answered and ring.stream !=null:
		ring.play()
		#await get_tree().create_timer(10.0).timeout
		#if not answered and ring.stream !=null:
			#ring.play()

#func _input(event: InputEvent) -> void:
	#if player_near and Input.is_key_pressed(KEY_E):
		#label.text = "I KNOW WHERE ARE YOU"
		#label.position = Vector3(0,0.5,0)
		#label.visible = true


func _on_near_body_entered(body: Node3D) -> void:
	if body is CharacterBody3D:
		player_near = true
		label.text = "PRESS E TO ANSWER"
		label.visible = true

func _on_near_body_exited(body: Node3D) -> void:
	if body is CharacterBody3D:
		player_near = false
		#if not answered:
		label.visible = false

func _unhandled_input(_event: InputEvent) -> void:
	if player_near and not answered:
		if Input.is_key_pressed(KEY_E):
			answer_call()

func _on_ring_finished():
	if not answered and ring.stream != null:
		ring.play()


func answer_call():
	answered = true
	ring.stop()
	label.text = "I KNOW YOU ARE THERE..."
	label.visible = true
	
	# Play voice recording
	#if message.stream != null:
		#message.play()
		
	await get_tree().create_timer(4.0).timeout
	label.visible = false
