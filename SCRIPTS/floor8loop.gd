extends Area3D
@onready var animation = $"../trolley/AnimationPlayer"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _on_body_entered(body: Node3D) -> void:
	if body.name == "player":
		$"../trolley/AnimationPlayer".play("trolleymove")
