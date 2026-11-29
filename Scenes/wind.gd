extends Area2D

var wind_sound=AudioStreamPlayer.new()

func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	add_child(wind_sound)
	wind_sound.stream=preload("res://Assets/Sounds/wind.mp3")
	wind_sound.volume_db=-15
func _on_body_entered(body):
	if body.name=="Player":
		body.in_wind=true
		wind_sound.play()
func _on_body_exited(body):
	if body.name=="Player":
		body.in_wind=false
		wind_sound.stop()
