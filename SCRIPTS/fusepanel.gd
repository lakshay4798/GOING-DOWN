extends  Node3D

@onready var fuses = [$fuse,$fuse2 ,$fuse3]
@onready var label = $Label3D
@onready var fuse_sound = $fuse_sound
@onready var animation = $AnimationPlayer
var count:int = 0

func _ready() -> void:
	for f in fuses:
		f.visible = false

#func _input(event: InputEvent) -> void:
	#if Input.is_key_pressed(KEY_E):
		#$AnimationPlayer.play("electrical")

func show_next_fuse() -> void:
	if count >= 3:
		return
	fuses[count].visible = true
	count += 1
	label.text = str(count) + " / 3 FUSES FOUND"
	if fuse_sound:
		fuse_sound.play()
	if count == 3:
		label.text = "POWER RESTORED"
		await get_tree().create_timer(3.0).timeout
		$AnimationPlayer.play_backwards("electrical")


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body is CharacterBody3D:
		print("body found")
		#await get_tree().create_timer(3.0).timeout
		$AnimationPlayer.play("electrical")

		#if Input.is_key_pressed(KEY_E):
			#print("keypressed")
			#$AnimationPlayer.play("electrical")


func _on_area_3d_body_exited(body: Node3D) -> void:
	if body is CharacterBody3D:
		$AnimationPlayer.play_backwards("electrical")
