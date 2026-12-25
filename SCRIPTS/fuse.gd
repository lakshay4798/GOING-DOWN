extends Area3D


var collected := false


func interact() -> void:
	print("FUSE INTERACT CALLED")
	if collected:
		return
	var player = get_tree().current_scene.get_node("player")
	#if player == null:
		#print("PLAYER NOT FOUND")
		#return
	if player:
		print("PLAYER FOUND")
		collected = true
		player.add_fuse()
		queue_free()
