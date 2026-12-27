extends CharacterBody3D

@onready var Labelr = $CanvasLayer/Label
@onready var camera = $Camera3D
@onready var ray = $Camera3D/RayCast3D
@onready var dot = $CanvasLayer/dot
@onready var waittime:float  = 3
@onready var transition_duration : float = 1.5
@export var start_angle_camera : float = 0
@export var normal_angle_camera : float = 0 
@export var speed = 0.0
@export var JUMP_VELOCITY = 0.0
@onready var fuse_label = $CanvasLayer/fuse_label

var fuses_held: int = 0
var has_key: bool = false
var mouse = 0.003
var fuse_collected : int = 0

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	var faderect = $CanvasLayer/faderect
	faderect.color.a = 1.0
	var tween := create_tween()
	tween.tween_property(faderect, "color:a" , 0.0 ,3.0 )
	
	
	var scene_name = get_tree().current_scene.name.to_lower()
	var floor_number = scene_name.trim_prefix("floor").to_int()
	var suffix = "th"
	
	if floor_number %100 < 11 or floor_number %100 >13:
		match floor_number % 10:
			1:
				suffix = "st"
			2:
				suffix = "nd"
			3:
				suffix = "rd"
	Labelr.text = "YOU ARE AT %d%s FLOOR" %  [floor_number , suffix]
	#var Labelr = $CanvasLayer/Label
	Labelr.modulate.a = 0.0
	var labeltween := create_tween()
	labeltween.tween_property(Labelr, "modulate:a" , 1.0 , 1.5)
	labeltween.tween_property(Labelr , "modulate:a" , 0.0 , 3.0)
	
	fuse_label.visible = false
	
	#for camera top start skow motionsss
	#rotation_degrees.x = start_angle_camera
	#var cameratween = create_tween()
	#cameratween.tween_interval(waittime)
	#cameratween.tween_property(self, "rotation_degrees:x", start_angle_camera, transition_duration)\
		#.set_trans(Tween.TRANS_SINE)\
		#.set_ease(Tween.EASE_IN_OUT)



func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x * mouse)
		camera.rotate_x(-event.relative.y * mouse)
		camera.rotation.x = clamp(camera.rotation.x , deg_to_rad(-80), deg_to_rad(80))


func _process(_delta: float) -> void:
	var target = ray.get_collider() if ray.is_colliding() else null
	
	if is_instance_valid(target) and target.is_in_group("interactable"):
		dot.visible = true
	else:
		dot.visible = false


func _input(_event: InputEvent) -> void:
	if Input.is_key_pressed(KEY_SHIFT):
		speed = 50
	else:
		speed = 5
	if Input.is_key_pressed(KEY_R):
		get_tree().reload_current_scene()

	if _event is InputEventMouseButton and _event.button_index == MOUSE_BUTTON_LEFT and _event.pressed:
		var target = ray.get_collider() if ray.is_colliding() else null
		if not is_instance_valid(target):
			return
			
		if target.is_in_group("interactable"):
			if target.has_method("interact"):
				target.interact()
			elif target.get_parent() and target.get_parent().has_method("interact"):
				if target.get_parent().has_method("drawer"):
					target.get_parent().interact(target)
				else:
					target.get_parent().interact()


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

func screen_shake(strength:float = 0.08, duration:float = 0.5) -> void:
	var original_position = camera.position
	var elapsed := 0.0
	while elapsed < duration:
		camera.position = original_position + Vector3(
			randf_range(-strength , strength),
			randf_range(-strength , strength),
			0
		)
		await get_tree().process_frame
		elapsed += get_process_delta_time()
	camera.position = original_position


func _on_trialteleport_body_entered(body: Node3D) -> void:
	if body.name == "player":
		set_physics_process(false)
		await get_tree().create_timer(2.0).timeout
		set_physics_process(true)
		global_position = Vector3(10,20,20)


func _on_knockingsound_body_entered(body: Node3D) -> void:
	if body.name == "player":
		$"../doors/door3/knockingsound/knockingsound".play()

func add_fuse() -> void:
	fuse_collected += 1
	fuse_label.visible = true
	fuse_label.text = "FUSES: %d/3" % fuse_collected
	print("fuses collected" , fuse_collected)
	var panel = get_tree().current_scene.find_child("fusepanel" , true , false)
	if panel and panel.has_method("show_next_fuse"):
		panel.show_next_fuse()
