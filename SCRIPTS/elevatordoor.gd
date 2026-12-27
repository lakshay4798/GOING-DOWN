extends Node3D

@onready var animation = $AnimationPlayer
@onready var sound = $sound
@onready var sound2 = $sound2
@onready var sound3 = $sound3
@onready var label = $Label3D
@export var notopenyet : bool = false
@export var fake : bool = false
@export_enum("Dead", "FalseResponse", "Closing", "Knocking", "RealExit")
var elevator_type: String = "Dead"

var nearelevatordoor : bool = false
var isgate :bool = false

func _ready() -> void:
	pass

func _input(_event: InputEvent) -> void:
	if nearelevatordoor and not isgate and Input.is_key_pressed(KEY_Q):
		elevatoropen()

#func interact() -> void:
	#print("ELEVATOR INTERACTED: ", elevator_type)
	#if notopenyet:
		#print("not open")
		##sound3.play()
		#$Label3D.visible = true
		#await  get_tree().create_timer(5).timeout
		#$Label3D.visible = false
		#return
		#
	##print("elevator clicked ! is gate:" , isgate)
	#if not isgate and not animation.is_playing():
		#print("ENTERED CONDITION")
		#match elevator_type:
			#"Dead":
				#print("DEad WORKING")
				#pass
			#"FalseResponse":
				#print("FALSE RESPONSE WORKING")
				#sound2.play()
				#sound3.play()
				##await get_tree().create_timer(3.0).timeout
				##label.visible = false
			#"Closing":
				#print("closing")
			#"Knocking":
				#print("KNOCKING")
			#"RealExit":
				#print("exit")
			#_:
				#print("UNKNOWN ELEVATOR TYPE")

func interact() -> void:
	print("--------------------")
	print("INTERACTED: ", name)
	print("TYPE: ", elevator_type)
	print("NOT OPEN YET: ", notopenyet)
	print("IS GATE: ", isgate)
	print("ANIMATION: ", animation.is_playing())

	if notopenyet:
		print("ELEVATOR LOCKED")
		label.visible = true
		await get_tree().create_timer(5.0).timeout
		label.visible = false
		return

	if isgate:
		print("GATE IS ALREADY OPEN")
		return

	if animation.is_playing():
		print("ANIMATION IS PLAYING")
		return

	print("ENTERED CONDITION")

	match elevator_type:
		"Dead":
			print("DEAD ELEVATOR")
		"FalseResponse":
			print("FALSE RESPONSE WORKING")
			sound2.play()
			sound3.play()
		"Closing":
			print("CLOSING ELEVATOR")
			elevatoropen()
		"Knocking":
			print("KNOCKING ELEVATOR")
			sound3.play()
		"RealExit":
			print("REAL EXIT")
			elevatoropen()
		_:
			print("UNKNOWN TYPE")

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
