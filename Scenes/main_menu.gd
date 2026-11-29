extends Control


func _ready():
	$Options.hide()
	$Buttons/Play.pressed.connect(play)
	$Buttons/Settings.pressed.connect(open_settings)
	$Buttons/Exit.pressed.connect(exit)
	$Options/Back.pressed.connect(close_settings)
func play():
	get_tree().change_scene_to_file("res://Scenes/level1.tscn")
func open_settings():
	$Buttons.hide()
	$Title.hide()
	$Subtitle.hide()
	$Options.show()
func close_settings():
	$Options.hide()
	$Title.show()
	$Subtitle.show()
	$Buttons.show()
func exit():
	get_tree().quit()
