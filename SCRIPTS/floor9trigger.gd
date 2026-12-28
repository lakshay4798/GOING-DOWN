extends Area3D

@onready var wall = $"../../../CSGBox3D7/CSGBox3D3"
@onready var wallgreen = $"../../../CSGBox3D8/CSGBox3D3"
@onready var animation = $"../AnimationPlayer"
@onready var door = $"../../../door4"
@onready var sound = $sound

var event_started := false

func _ready() -> void:
	wall.visible = false
	wallgreen.visible = false
	door.visible = false

func _on_body_entered(body: Node3D) -> void:
	if body.name != "player":
		return
	if event_started:
		return
	
	event_started = true
	animation.play("room903_event")
	
	await get_tree().create_timer(11.0).timeout
	
	sound.play()
	door.visible =  true
	wall.visible = true
	wallgreen.visible = true
	
	print("room 903 evnt start")
