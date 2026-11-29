extends AudioStreamPlayer


func _ready():
	process_mode=Node.PROCESS_MODE_ALWAYS
	stream=preload("res://Assets/Sounds/music.mp3")
	volume_db=-16
	play()
