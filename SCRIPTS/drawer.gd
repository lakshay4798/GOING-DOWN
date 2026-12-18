extends Node3D

@onready var animation = $AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _input(event: InputEvent) -> void:
	if Input.is_key_pressed(KEY_O):
		drawer()

func drawer():
	$AnimationPlayer.play("drawer1")
	#await  get_tree().create_timer(2.0).timeout
	#$AnimationPlayer.play("drawerclose")
