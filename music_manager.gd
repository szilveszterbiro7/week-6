extends AudioStreamPlayer


func _ready():
	process_mode=Node.PROCESS_MODE_ALWAYS
	stream=preload("res://Assets/Sounds/music.mp3")
	stream.loop=true
	volume_db=-10
	play()
