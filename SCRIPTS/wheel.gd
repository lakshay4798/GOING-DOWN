extends Area3D
signal valve_completed

var nearwheel :bool = false
var rotation_complete : bool = false
var rotated_amt : float = 0.0
var water_draining:bool = false
#var water_start_y:float
#var rise_tween: Tween
#
#@export var rise_height :float = 0.8
#@export var rise_duration: float = 90.0
@export var rotation_speed : float = 100.0
@export var total_rotation : float = 360.0
@onready var water = $"../../water"
@onready var wheel = $".."
@onready var doorexit = $"../../door4"
@onready var soundwheel = $"../soundwheel"
@onready var drainsound = $"../waterdrain"

func _ready() -> void:
	pass
	#water_start_y = water.position.y
	#rise_tween = create_tween()
	#rise_tween.tween_property(
		#water,
		#"position:y",
		#water_start_y + rise_height,
		#rise_duration
	#)

func _process(_delta: float) -> void:
	if nearwheel and not rotation_complete:
		if Input.is_key_pressed(KEY_E):
			if not soundwheel.playing:
				soundwheel.play()
			wheelrevolve(_delta)
		else:
			soundwheel.stop()
	else:
		soundwheel.stop()

func _on_body_entered(_body: Node3D) -> void:
	if _body.name == "player":
		print("area detect")
		nearwheel = true

#func _on_body_exited(_body: Node3D) -> void:
	#if _body.name == "player":
		#print("player gone")
		#nearwheel = false


func wheelrevolve(_delta:float) -> void:
	if rotation_complete:
		return
	var amount = rotation_speed * _delta
	amount = min(amount,total_rotation - rotated_amt)
	wheel.rotate_object_local(Vector3(0,1,0),deg_to_rad(amount))
	rotated_amt += amount
	print("Rotated: ", rotated_amt)
	if rotated_amt >= total_rotation:
		rotation_complete = true
		#if rise_tween and rise_tween.is_running():
			#rise_tween.kill()
		valve_completed.emit()
		start_water_draining()
		doorexit.allow_e = true
		print("Water draining start!")

func start_water_draining() -> void:
	if water_draining:
		return
	water_draining = true
	drainsound.play(5)
	var tween = create_tween()
	tween.tween_property(water, "position:y", -6.0, 20.0)
	await tween.finished
	#await get_tree().create
	drainsound.stop()
