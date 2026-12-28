extends Node3D

@onready var animation = $AnimationPlayer
@onready var sound = $sound
@onready var sound2 = $sound2
@onready var sound3 = $sound3
@export var autoopen : bool = false
@onready var label = $Label3D
@export var notopenyet : bool = false
@export var fake : bool = false
@export_enum("Dead", "FalseResponse", "Closing", "Knocking", "RealExit")

var elevator_type: String = "Dead"


var nearelevatordoor : bool = false
var isgate :bool = false
var player_entered := false

func _ready() -> void:
	if autoopen:
		autoopen = true
		await get_tree().create_timer(1.5).timeout
		elevatoropen()

func _input(_event: InputEvent) -> void:
	if nearelevatordoor and not isgate and Input.is_key_pressed(KEY_Q):
		elevatoropen()

func interact() -> void:
		
	if notopenyet:
		label.visible = true
		await get_tree().create_timer(5.0).timeout
		label.visible = false
		return
		
	if isgate:
		return
		
	if animation.is_playing():
		return
		
	match elevator_type:
		"Dead":
			pass
		"FalseResponse":
			#sound2.play()
			sound3.play()
		"Closing":
			falseelvator()
			label.text = "ERROR"
			label.modulate = Color.RED
			label.visible = true
			await get_tree().create_timer(3.0).timeout
			label.visible = false
			
		"Knocking": 
			$sound4.play()
		"RealExit":
			elevatoropen()


func falseelvator():
	$AnimationPlayer.play("DoorOpen")
	sound.play()
	#var player = get_tree().current_scene.find_child("player", true, false)
	#print("player found")
	#if player:
		#player.screen_shake(0.08, 0.6)
	if has_node("StaticBody3D/CollisionShape3D"):
		$StaticBody3D/CollisionShape3D.disabled = true
		$StaticBody3D2/CollisionShape3D.disabled = true
		
	#await get_tree().create_timer(1.0).timeout
	#
	#$AnimationPlayer.play_backwards("DoorOpen")
	#$StaticBody3D/CollisionShape3D.disabled = false
	#$StaticBody3D2/CollisionShape3D.disabled = false


func elevatoropen():
	$AnimationPlayer.play("DoorOpen")
	sound.play()

	if has_node("StaticBody3D/CollisionShape3D"):
		$StaticBody3D/CollisionShape3D.disabled = true
		$StaticBody3D2/CollisionShape3D.disabled = true
	sound2.play()

	await get_tree().create_timer(3.0).timeout

	$AnimationPlayer.play_backwards("DoorOpen")
	sound.play()
	
	$StaticBody3D/CollisionShape3D.disabled = false
	$StaticBody3D2/CollisionShape3D.disabled = false


func _on_near_body_entered(body: Node3D) -> void:
	if body.name == "player":
		nearelevatordoor = true

func _on_near_body_exited(body: Node3D) -> void:
	if body.name == "player":
		nearelevatordoor = false


func _on_entryarea_body_entered(body: Node3D) -> void:
	if elevator_type != "Closing":
		return
	if body.name == "player" and not player_entered:
		player_entered = true
		body.set_physics_process(false)
		sound3.play()
		body.screen_shake(0.12,10)
		await get_tree().create_timer(10).timeout
		body.set_physics_process(true)
