extends Area3D

var collected := false

func _ready() -> void:
	pass
	#body_entered.connect(_on_body_entered)


func _on_body_entered(body : Node3D) -> void:
	if collected:
			return
	if not body is CharacterBody3D:
		return
	collected = true
	print ("fuse collected")
	queue_free()
	
#func intertact() -> void:
	#if collected

func _input(event: InputEvent) -> void:
	if Input.is_key_pressed(KEY_E):
		queue_free()
