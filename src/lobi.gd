extends Control
var conf = ConfigFile.new()
#Başlatım
func _ready():
	$YenküpLevha.text = str(ProjectSettings.get_setting("application/config/name")) + " " + str(ProjectSettings.get_setting("application/config/version"))
	get_tree().paused = false
	conf.set_value("Arayüz", "Ekran", 2)
	conf.set_value("Arayüz","Ekran","en")
	conf.load("user://Yenküp.conf")
	TranslationServer.set_locale(conf.get_value("Arayüz","Çeviri"))
	if conf.get_value("Arayüz","Müzik") == true:
		$Ayarlar/AyarlarPencere/Müzikaç.texture_normal = load("res://assets/Düğme/Müzik.png")
		$Ayarlar/AyarlarPencere/Müzikaç.texture_pressed = load("res://assets/Düğme/MüzikBas.png")
	else: 
		$Ayarlar/AyarlarPencere/Müzikaç.texture_normal = load("res://assets/Düğme/Müzikyok.png")
		$Ayarlar/AyarlarPencere/Müzikaç.texture_pressed = load("res://assets/Düğme/MüzikyokBas.png")
	DisplayServer.window_set_mode(conf.get_value("Arayüz", "Ekran"))
#Oyna
func _on_oyna_düğme_released():
	$Oyna/OyunModu.show()
func _on_oyun_modu_close_requested():
	$"Oyna/OyunModu".hide()
func _on_klasik_released():
	get_tree().change_scene_to_file("res://scene/Yenküp.tscn")
func _on_kolay_released():
	get_tree().change_scene_to_file("res://scene/Yenküpkolay.tscn")
func _on_hikaye_released():
	get_tree().change_scene_to_file("res://scene/Yenküphikaye.tscn")
func _on_orjinal_released():
	get_tree().change_scene_to_file("res://scene/Yenküp2d.tscn")
#Öğretici
func _on_öğretici_düğme_released():
	$Öğretici/ÖğreticiPencere.show()
	if conf.get_value("Arayüz","Çeviri") == "en":
		$Öğretici/ÖğreticiPencere/EN.show()
		$Öğretici/ÖğreticiPencere/EN.autoplay()
	else:
		$Öğretici/ÖğreticiPencere/TR.show()
		$Öğretici/ÖğreticiPencere/TR.play()
func _on_öğreten_pencere_close_requested():
	$Öğretici/ÖğreticiPencere.hide()
	$Öğretici/ÖğreticiPencere/EN.stop()
	$Öğretici/ÖğreticiPencere/TR.stop()
#Hikaye
func _on_hikaye_düğme_released():
	$Hikaye/HikayePencere.show()
func _on_hikaye_pencere_close_requested():
	$Hikaye/HikayePencere.hide()
	$Hikaye/HikayePencere/HikayeBaşlat/Hikaye.stop()
	$Hikaye/HikayePencere/HikayeBaşlat/Hikaye.hide()
func _on_hikaye_başlat_released() -> void:
	$Hikaye/HikayePencere/HikayeBaşlat/Hikaye.show()
	$Hikaye/HikayePencere/HikayeBaşlat/Hikaye.play()
#Ayarlar
func _on_ayarlar_düğme_released():
	$Ayarlar/AyarlarPencere.show()
func _on_ayarlar_close_requested():
	$Ayarlar/AyarlarPencere.hide()
	conf.save("user://Yenküp.conf") 
func _on_color_picker_color_changed(color: Color) -> void:
	conf.set_value("Yenküp", "Renk", Color($"Ayarlar/AyarlarPencere/Yenküprenk".color)) 
func _on_gündüz_released() -> void:
	conf.set_value("Gökyüzü","Renk", Color(0.5,0.7,1))
func _on_akşam_released() -> void:
	conf.set_value("Gökyüzü","Renk", Color(0.2,0.4,0.5))
func _on_gece_released() -> void:
	conf.set_value("Gökyüzü","Renk", Color(0,0.05,0.2))
func _on_bulutlu_released() -> void:
	conf.set_value("Gökyüzü","Renk", Color(0.7,0.7,0.7))
func _on_müzik_released() -> void:
	if conf.get_value("Arayüz","Müzik") == true:
		$Ayarlar/AyarlarPencere/Müzikaç.texture_normal = load("res://assets/Düğme/Müzikyok.png")
		conf.set_value("Arayüz","Müzik",false)
	else:
		$Ayarlar/AyarlarPencere/Müzikaç.texture_normal = load("res://assets/Düğme/Müzik.png")
		conf.set_value("Arayüz","Müzik",true)
func _on_tr_released() -> void:
	conf.set_value("Arayüz","Çeviri","tr")
func _on_en_released() -> void:
	conf.set_value("Arayüz","Çeviri","en")
func _on_tam_ekran_released() -> void:
	if DisplayServer.window_get_mode() != DisplayServer.WINDOW_MODE_FULLSCREEN:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
		conf.set_value("Arayüz", "Ekran", 1)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_MAXIMIZED)
		conf.set_value("Arayüz", "Ekran", 0)
#Atıf
func _on_atıf_düğme_released():
	$Atıflar/AtıfPencere.show()
func _on_kredit_pencere_close_requested():
	$Atıflar/AtıfPencere.hide()
#Çık
func _on_çık_düğme_released():
	conf.save("user://Yenküp.conf")
	get_tree().quit()
