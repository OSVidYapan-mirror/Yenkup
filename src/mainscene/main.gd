extends Node3D
var conf = ConfigFile.new()
#Başlangıç
func _ready():
#Ayar yüklemesi
	conf.set_value("Yenküp","Renk", Color(1,1,0))
	conf.set_value("Gökyüzü","Renk", Color(0.5,0.7,1))
	conf.load("user://Yenküp.conf")
	$Yenküp/Yenküp.mesh.material.albedo_color = conf.get_value("Yenküp","Renk")
	$Yüzey/Gökyüzü.environment.background_color = conf.get_value("Gökyüzü","Renk")
	$Yüzey/Müzik.playing = conf.get_value("Arayüz","Müzik")
	Yenküp.score = 0
	get_tree().paused = false
	$Yenküp.position=Vector3(randi_range(-55,55), (0), randi_range(-49,49))
	$Yenküp.rotate_y(randi_range(0, 1))
	$Pide.position=Vector3(randi_range(-55,55), (0), randi_range(-55,55))
	$Ekmek.position=Vector3(randi_range(-55,55), (0), randi_range(-55,55))
	$Simit.position=Vector3(randi_range(-55,55), (0), randi_range(-55,55))
	$Poğaça.position=Vector3(randi_range(-55,55), (0), randi_range(-55,55))
	$C41.position=Vector3(randi_range(-55,55), (-0.99), randi_range(-55,55))
	$C42.position=Vector3(randi_range(-55,55), (-0.99), randi_range(-55,55))
	$C43.position=Vector3(randi_range(-55,55), (-0.99), randi_range(-55,55))
	$C44.position=Vector3(randi_range(-55,55), (-0.99), randi_range(-55,55))
	$GizliYerküp.position=Vector3(randi_range(-55,55), (0), randi_range(-55,55))
	$Kutu1.position=Vector3(randi_range(-55,55), (0), randi_range(-55,55))
	$Kutu2.position=Vector3(randi_range(-55,55), (0), randi_range(-55,55))
	$Kutu3.position=Vector3(randi_range(-55,55), (0.035), randi_range(-55,55))
	$Yüzey/Ağaç1.position=Vector3(randf_range(-0.5,0.5), (0.05), randf_range(-0.5,0.5))
	$Yüzey/Ağaç2.position=Vector3(randf_range(-0.5,0.5), (0.05), randf_range(-0.5,0.5))
	$Yüzey/Ağaç3.position=Vector3(randf_range(-0.5,0.5), (0.05), randf_range(-0.5,0.5))
	$Yüzey/Ağaç4.position=Vector3(randf_range(-0.5,0.5), (0.05), randf_range(-0.5,0.5))
	$Yüzey/Ağaç5.position=Vector3(randf_range(-0.5,0.5), (0.05), randf_range(-0.5,0.5))
#Kolay Mod???
	if $C45 == null:
		$Yağlama.position=Vector3(randi_range(-55,55), (0), randi_range(-55,55))
		$Açma.position=Vector3(randi_range(-55,55), (0), randi_range(-55,55))
	else:
		$C45.position=Vector3(randi_range(-49,49), (-0.99), randi_range(-49,49))
		$C46.position=Vector3(randi_range(-49,49), (-0.99), randi_range(-49,49))
		$C47.position=Vector3(randi_range(-49,49), (-0.99), randi_range(-49,49))
		$Kutu4.position=Vector3(randi_range(-49,49), (-0.99), randi_range(-49,49))
#Hava durumları
	if $Yüzey/Gökyüzü.environment.background_color == Color(0.2,0.4,0.5):
		$Yüzey/Gökyüzü/Işık.light_energy = 1.5
	elif  $Yüzey/Gökyüzü.environment.background_color == Color(0.7,0.7,0.7):
		$Yüzey/Gökyüzü/Işık.light_energy = 1
		$Yüzey/Ağaç1/Yaprak.mesh.material.albedo_color = Color(1,1,1)
		$Yüzey/Ağaç2/Yaprak.mesh.material.albedo_color = Color(1,1,1)
		$Yüzey/Ağaç3/Yaprak.mesh.material.albedo_color = Color(1,1,1)
		$Yüzey/Ağaç4/Yaprak.mesh.material.albedo_color = Color(1,1,1)
		$Yüzey/Ağaç5/Yaprak.mesh.material.albedo_color = Color(1,1,1)
		$Yüzey/Yüzey.mesh.material.albedo_color = Color(1,1,1)
	elif  $Yüzey/Gökyüzü.environment.background_color == Color(0,0.05,0.2):
		$Yüzey/Gökyüzü/Işık.light_energy = 0.3

#Sürekli olan olaylar
func _physics_process(delta: float):
	$Path3D/PathFollow3D.progress += 200 * delta
	if $Path3DYakın/PathFollow3D != null:
		$Path3DYakın/PathFollow3D.progress += 75 * delta
	$Yüzey/UI/Puan.text = str(Yenküp.score)
	if $Yemezküp != null:
		$Yemezküp.look_at($"../Yenküp".position)
		$Yemezküp.look_at($Yenküp.transform.origin, Vector3.UP)
		if Yenküp.score > 49:
			$Yüzey/UI/Son.show()
			$Yüzey/UI/Son/RekorSon.show()
			get_tree().paused = true
