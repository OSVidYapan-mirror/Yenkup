extends CanvasLayer
func _on_menü_düğme_released():
	get_tree().paused = true
	$Kontroller/Menü/Menü.show()
func _on_menü_close_requested() -> void:
	$Kontroller/Menü/Menü.hide()
	get_tree().paused = false
func _on_ev_released() -> void:
	get_tree().change_scene_to_file("res://scene/Lobi.tscn")
func _on_yinele_düğme_released():
	get_tree().reload_current_scene()
func _on_kamera_düğme_released():
	if $"../.." != null:
		pass
	else:
		if not $"../../Yenküp"== null:
			if $"../../Yenküp/KameraArka".current:
				$"../../Yenküp/KameraÖn".make_current()
			elif $"../../Yenküp/KameraÖn".current:
				$"../../Yenküp/KameraIlk".make_current()
			else:
				$"../../Yenküp/KameraArka".make_current()
func _on_ev2_released() -> void:
		get_tree().change_scene_to_file("res://scene/Lobi.tscn")
func _on_yinele2_released() -> void:
		get_tree().reload_current_scene()
