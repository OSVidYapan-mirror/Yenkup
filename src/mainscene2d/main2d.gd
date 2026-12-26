extends TextureRect
var conf = ConfigFile.new()
func _ready() -> void:
	Yenküp.score = 0
	get_tree().paused = false
	conf.set_value("Yenküp","Renk", Color(1,1,0))
	conf.load("user://Yenküp.conf")
	$Yüzey/Müzik.playing = conf.get_value("Arayüz","Müzik")
	$Yenküp/Yenküp.color = conf.get_value("Yenküp","Renk")
	$C4.position = Vector2(randi_range(0,5000),randi_range(0,3000))
	$C42.position = Vector2(randi_range(0,5000),randi_range(50,3000))
	$C43.position = Vector2(randi_range(0,5000),randi_range(52,3142))
	$TuğlaDuvar/Ağaç.position = Vector2(randi_range(0,5000),randi_range(52,3000))
	$TuğlaDuvar/Ağaç2.position = Vector2(randi_range(0,5000),randi_range(52,3000))
	$TuğlaDuvar/Ağaç3.position = Vector2(randi_range(0,5000),randi_range(52,3000))
	$GizliYerküp.position = Vector2(randi_range(0,5000),randi_range(0,3000))
	$Yenküp.position = Vector2(randi_range(0,5060),randi_range(0,3000))
func _process(delta: float) -> void:
	$Path2D/PathFollow2D.progress += 5000 * delta
	$DönerDiken.rotation += PI * delta
	$Yüzey/UI/Puan.text = str(Yenküp.score)
