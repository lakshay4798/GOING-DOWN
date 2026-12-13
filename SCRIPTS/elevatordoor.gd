extends Node3D

@onready var animation = $AnimationPlayer

var nearelevatordoor : bool = false
var isgate :bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	#$StaticBody3D/CollisionShape3D.disabled = false
	#$StaticBody3D2/CollisionShape3D.disabled = false

func _input(event: InputEvent) -> void:
	if nearelevatordoor and not isgate and Input.is_key_pressed(KEY_Q):
		elevatoropen()

func elevatoropen():
	$AnimationPlayer.play("DoorOpen")

	if has_node("StaticBody3D/CollisionShape3D"):
		$StaticBody3D/CollisionShape3D.disabled = true
		$StaticBody3D2/CollisionShape3D.disabled = true

	await get_tree().create_timer(3.0).timeout

	$AnimationPlayer.play_backwards("DoorOpen")
	$StaticBody3D/CollisionShape3D.disabled = false
	$StaticBody3D2/CollisionShape3D.disabled = false


func _on_near_body_entered(body: Node3D) -> void:
	if body.name == "player":
		nearelevatordoor = true

func _on_near_body_exited(body: Node3D) -> void:
	if body.name == "player":
		nearelevatordoor = false
