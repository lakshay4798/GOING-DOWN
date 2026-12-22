extends Node3D

@onready var locked = $Label3D
@onready var open = $open
@onready var close = $close
@export var allow_e : bool = true
@onready var lockedsound = $lockedosund

var neardoor : bool = false
var isgateopen : bool = false


func _ready() -> void:
	locked.visible = false

func _input(_event: InputEvent) -> void:
	if neardoor and not isgateopen and Input.is_key_pressed(KEY_E):
		var player = get_tree().current_scene.find_child("player" , true , false)
		if player == null:
			return
		
		if allow_e or player.has_key:
			if player.has_key and not allow_e:
				player.has_key = false
				if player.has_node("keynode/key"):
					player.get_node("keynode/key").visible = false
			allow_e = true
			opendoor()
			print("Player has key: ", player.has_key)
		
		else:
			show_locked_message()
			lockedsound.play()


func show_locked_message():
	locked.visible = true
	await get_tree().create_timer(3.0).timeout
	locked.visible = false


func opendoor():
	isgateopen = true
	
	$AnimationPlayer.play("dooropen")
	open.play()
	
	if has_node("StaticBody3D/CollisionShape3D"):
		$StaticBody3D/CollisionShape3D.disabled = true
		$StaticBody3D2/CollisionShape3D.disabled = true

	await get_tree().create_timer(5.0).timeout

	$AnimationPlayer.play("doorclose")
	close.play()
	
	if has_node("StaticBody3D/CollisionShape3D"):
		$StaticBody3D/CollisionShape3D.disabled = false
		$StaticBody3D2/CollisionShape3D.disabled = false
	
	isgateopen = false


func _on_nearzone_body_entered(body: Node3D) -> void:
	if body.name == "player":
		neardoor = true

func _on_nearzone_body_exited(body: Node3D) -> void:
		if body.name == "player":
			neardoor = false
