extends CanvasLayer


var music_volume=100
var brightness=100
var tint=ColorRect.new()
var config=ConfigFile.new()

func _ready():
	layer=100
	tint.color=Color.TRANSPARENT
	add_child(tint)
	tint.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	tint.mouse_filter=Control.MOUSE_FILTER_IGNORE
	if config.load("user://settings.cfg")==OK:
		music_volume=config.get_value("audio", "music_volume", 100)
		brightness=config.get_value("display", "brightness", 100)
func set_music_volume(value):
	music_volume=value
	MusicManager.volume_linear=db_to_linear(-16)*value/100
func set_brightness(value):
	brightness=value
	if value<=100:
		tint.color=Color(0, 0, 0, (100.0-value)/100.0)
	else:
		tint.color=Color(1, 1, 1, (value-100.0)/200.0)
func save_settings():
	config.set_value("audio", "music_volume", music_volume)
	config.set_value("display", "brightness", brightness)
	config.save("user://settings.cfg")
