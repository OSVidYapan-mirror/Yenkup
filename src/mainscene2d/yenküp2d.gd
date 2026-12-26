extends CharacterBody2D
var score = 0
func _physics_process(_boş):
	velocity = transform.x * Input.get_axis("ui_down", "ui_up") * 350
	move_and_slide()
	if Input.is_action_pressed("rotate_right"):
		rotate(0.05)
	if Input.is_action_pressed("rotate_left"):
		rotate(-0.05)
func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("düşman"):
		get_tree().paused = true
		$"../Yüzey/UI/Son".show()
		$"../Yüzey/UI/Son/Son".show()
	elif area.is_in_group("yemek"):
		area.position = Vector2(randi_range(1,2900),randi_range(1,2900))
		Yenküp.score +=1
