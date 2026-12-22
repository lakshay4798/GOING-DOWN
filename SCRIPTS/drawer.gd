extends Node3D

@onready var animation = $AnimationPlayer
@export var contains_key : bool = false
#@export var key_scene: PackedScene
#@export var key_position: Vector3 = Vector3(0, 0.1, 0)
#@export var key_scale: Vector3 = Vector3(0.5, 0.5, 0.5)
#@export var key_rotation: Vector3 = Vector3.ZERO


var is_drawer1_open: bool = false
var neardrawer : bool = false
var key_taken : bool = false
var spawned_key :  Node3D

func _ready() -> void:
	$"CSGCombiner3D/1/key".visible = contains_key
	#if contains_key and key_scene:
		#spawned_key = key_scene.instantiate()
		#add_child(spawned_key)
		#spawned_key.position = key_position
		#spawned_key.scale = key_scale
		#spawned_key.rotation_degrees = key_position
		#print("key is in the drawer")
		

func _input(_event: InputEvent) -> void:
	#if Input.is_key_pressed(KEY_O):
		#drawer()
	#elif Input.is_key_pressed(KEY_P):
		#drawer2()
	if Input.is_key_pressed(KEY_P):
		print("P pressed | near:", neardrawer, " | open:", is_drawer1_open, " | has_key:", contains_key, " | taken:", key_taken)
	if Input.is_key_pressed(KEY_P) and neardrawer and contains_key and is_drawer1_open and not key_taken:
		$"CSGCombiner3D/1/key".visible =false
		var player = get_tree().current_scene.find_child("player", true , false)
		if player:
			player.has_key = true
			if player.has_node("keynode/key"):
				player.get_node("keynode/key").visible = true

func interact(target = null) -> void:
	if target and target.name == "StaticBody3D2":
		drawer2()
	else:
		drawer()


func drawer():
	is_drawer1_open = true
	$AnimationPlayer.play("drawer1")
	$open.play()
	await get_tree().create_timer(4.0).timeout
	$AnimationPlayer.play("drawerclose")
	$close.play()
	is_drawer1_open = false

func drawer2():
	$AnimationPlayer.play("drawer2")
	$open.play()
	await get_tree().create_timer(4.0).timeout
	$AnimationPlayer.play("drawerclose2")
	$close.play()


func _on_neardrawer_body_entered(body: Node3D) -> void:
	if body is CharacterBody3D:
		neardrawer = true


func _on_neardrawer_body_exited(body: Node3D) -> void:
	if body is CharacterBody3D:
		neardrawer = false
