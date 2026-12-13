extends CharacterBody3D

@onready var camera = $Camera3D
@onready var ray = $Camera3D/RayCast3D

@export var speed = 0.0
@export var JUMP_VELOCITY = 0.0
var mouse = 0.003

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x * mouse)
		camera.rotate_x(-event.relative.y * mouse)
		camera.rotation.x = clamp(camera.rotation.x , deg_to_rad(-80), deg_to_rad(80))

func _input(_event: InputEvent) -> void:
	if Input.is_key_pressed(KEY_SHIFT):
		speed = 50
	else:
		speed = 5
	if Input.is_key_pressed(KEY_R):
		get_tree().reload_current_scene()

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)

	move_and_slide()
	


func _on_trialteleport_body_entered(body: Node3D) -> void:
	if body.name == "player":
		set_physics_process(false)
		await get_tree().create_timer(2.0).timeout
		set_physics_process(true)
		global_position = Vector3(10,30,20)
