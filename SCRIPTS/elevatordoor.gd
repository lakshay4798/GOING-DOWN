extends Node3D

@onready var animation = $AnimationPlayer
@onready var sound = $sound
@onready var sound2 = $sound2
@onready var sound3 = $sound3
@export var notopenyet : bool = false
@export var fake : bool = false
@onready var label = $Label3D

var nearelevatordoor : bool = false
var isgate :bool = false

func _ready() -> void:
	pass

func _input(_event: InputEvent) -> void:
	if nearelevatordoor and not isgate and Input.is_key_pressed(KEY_Q):
		elevatoropen()

func interact() -> void:
	if notopenyet:
		sound3.play()
		$Label3D.visible = true
		await  get_tree().create_timer(5).timeout
		$Label3D.visible = false
		return
		
	#print("elevator clicked ! is gate:" , isgate)
	if not isgate and not animation.is_playing():
		elevatoropen()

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
