@tool
extends Node3D

@onready var locked = $Label3D
@onready var open = $open
@onready var close = $close
@export var allow_e : bool = true
@export var requires_fuses: bool = false
@export var door_color : Color = Color.BLACK
@export var sheet_color : Color = Color.BLACK
@export var cubo_color : Color = Color.BLACK

@onready var lockedsound = $lockedosund

var neardoor : bool = false
var isgateopen : bool = false


func _ready() -> void:
	locked.visible = false
	
	var mat := StandardMaterial3D.new()
	mat.albedo_color = door_color
	$BODY.set_surface_override_material(0, mat)
	var strip_mat := StandardMaterial3D.new()
	strip_mat.albedo_color = sheet_color
	$"SHEET METAL".set_surface_override_material(0, strip_mat)
	var cube := StandardMaterial3D.new()
	cube.albedo_color = cubo_color
	$Cubo.set_surface_override_material(0 , cube)


func _input(_event: InputEvent) -> void:
	if neardoor and not isgateopen and Input.is_key_pressed(KEY_E):
		var player = get_tree().current_scene.find_child("player" , true , false)
		if player == null:
			return
		
		if requires_fuses:
			if player.fuse_collected >= 3:
				allow_e = true
			else:
				show_locked_message()
				lockedsound.play()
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
