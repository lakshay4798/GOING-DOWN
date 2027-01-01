extends Area3D
signal valve_completed

var nearwheel :bool = false
var rotation_complete : bool = false
var rotated_amt : float = 0.0
var water_draining:bool = false

@export var rotation_speed : float = 100.0
@export var total_rotation : float = 360.0
@onready var water = $"../../water"
@onready var wheel = $".."

func _process(delta: float) -> void:
	if nearwheel and not rotation_complete:
		if Input.is_key_pressed(KEY_E):
			wheelrevolve(delta)

func _on_body_entered(_body: Node3D) -> void:
	if _body.name == "player":
		print("area detect")
		nearwheel = true

func _on_body_exited(_body: Node3D) -> void:
	if _body.name == "player":
		print("player gone")
		nearwheel = false


func wheelrevolve(_delta:float) -> void:
	var amount = rotation_speed * _delta
	amount = min(amount,total_rotation - rotated_amt)
	wheel.rotate_object_local(Vector3(0,1,0),deg_to_rad(amount))
	rotated_amt += amount
	
	if rotated_amt >= total_rotation:
		rotation_complete = true
		valve_completed.emit()
		start_water_draining()

func start_water_draining() -> void:
	if water_draining:
		return
	water_draining = true
	var tween = create_tween()
	tween.tween_property(water, "position:y", -2.0, 15.0)
	await tween.finished
	print("Water completely drained!")
