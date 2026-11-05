extends CharacterBody3D

func _physics_process(_delta):
	var direction=($"../Yenküp".position-position)
	velocity=direction * 0.7
	velocity.y=0
	look_at($"../Yenküp".position)
	move_and_slide()
func _on_area_3d_area_entered(area: Area3D) -> void:
	if area.is_in_group("c4"):
		self.position = Vector3(randi_range(-48,48), (0), randi_range(-48,48))
	if area.name == "Kardeş":
		process_mode = ProcessMode.PROCESS_MODE_DISABLED 
		$"../Yüzey/Müzik".stop()
		$"../Yüzey/UI/SonPencere".show()
		$"../Yüzey/UI/SonPencere/MultuSon".show()
