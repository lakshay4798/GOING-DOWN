extends Area3D
@onready var animation = $"../trolley/AnimationPlayer"
@onready var sound = $"../trolley/sound"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _on_body_entered(body: Node3D) -> void:
	if body.name == "player":
		$"../trolley/AnimationPlayer".play("trolleymove")
		$"../trolley/sound".play()
		await get_tree().create_timer(7).timeout
		$"../trolley/sound".stop()
		await get_tree().create_timer(3.0).timeout
		$"../trolley/AnimationPlayer".play("circleloop")
		await get_tree().create_timer(100.0).timeout
		$"../trolley/AnimationPlayer".stop()


func _on_circleloop_body_entered(_body: Node3D) -> void:
	pass # Replace with function body.
