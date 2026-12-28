extends Node3D

@onready var screen = $CSGCombiner3D/screen
@onready var screen2 = $CSGCombiner3D/screen2
@onready var sound = $sound

@export var floor9: bool = false

var neartvbutton := false
var tv_on := false


func _ready() -> void:
	screen.visible = true
	screen2.visible = false

func _input(_event: InputEvent) -> void:
	#if event.is_action_pressed("inter") and neartvbutton and not tv_on:
	if Input.is_key_pressed(KEY_E)and neartvbutton and not tv_on:
		inter()

func inter() -> void:
	print("TV INTERACT CALLED")
	if not neartvbutton or tv_on:
		return
	tv_on = true
	if floor9:
		screen.visible = false
		screen2.visible = true
		sound.play()
		#await get_tree().create_timer(5.0).time
		#
	screen.material.albedo_color = Color.DARK_ORANGE
	print("TV TURNED ON")


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.name == "player":
		print("BUTTON AREA ENTERED: ", body.name)
		neartvbutton = true


func _on_area_3d_body_exited(body: Node3D) -> void:
	if body.name == "player":
		print("BUTTON AREA EXITED: ", body.name)
		neartvbutton = false
