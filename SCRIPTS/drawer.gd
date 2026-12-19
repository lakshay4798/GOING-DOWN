extends Node3D

@onready var animation = $AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _input(_event: InputEvent) -> void:
	if Input.is_key_pressed(KEY_O):
		drawer()
	elif Input.is_key_pressed(KEY_P):
		drawer2()
	if Input.is_key_pressed(KEY_M):
		$"CSGCombiner3D/1/key".visible =false

func interact(target = null) -> void:
	if target and target.name == "StaticBody3D2":
		drawer2()
	else:
		drawer()
		
		#drawer2()


func drawer():
	$AnimationPlayer.play("drawer1")
	$open.play()
	await get_tree().create_timer(4.0).timeout
	$AnimationPlayer.play("drawerclose")
	$close.play()

func drawer2():
	$AnimationPlayer.play("drawer2")
	$open.play()
	await get_tree().create_timer(4.0).timeout
	$AnimationPlayer.play("drawerclose2")
	$close.play()
