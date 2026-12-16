extends CharacterBody3D
@export var score = 0
func _physics_process(delta):
	var direction := (transform.basis * Vector3(Input.get_vector("ui_cancel", "ui_cancel", "ui_up", "ui_down").x, 0, Input.get_vector("ui_cancel", "ui_cancel", "ui_up", "ui_down").y))
	velocity.y -= 10 * delta
	if Input.is_action_pressed("rotate_right"):
		rotate_y(-0.025)
	if Input.is_action_pressed("rotate_left"):
		rotate_y(0.025)
	if Input.is_action_just_pressed("ui_jump") && is_on_floor():
		velocity.y = 5
	velocity.x = direction.x * 10
	velocity.z = direction.z * 10
	move_and_slide()
func _on_area_3d_area_entered(area: Area3D) -> void:
	if area.is_in_group("düşman"):
		get_tree().paused = true
		$"../Yüzey/UI/Son".show()
		if $"../Yemezküp" == null:
			$"../Yüzey/UI/Son/Son".show()
		else:
			$"../Yüzey/UI/Son/ÜzgünSon".show()
	elif area.is_in_group("yemek"):
		Yenküp.score +=1
		area.position = Vector3(randi_range(-50,50), (0), randi_range(-50,50))
	elif area.name == "Yemezküp":
		$"../Yüzey/UI/Son".show()
		$"../Yüzey/UI/Son/MutluSon?".show()
		get_tree().paused = true
