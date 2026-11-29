extends Control


func _ready():
	$Options/ControlsButton.pressed.connect(toggle_controls)
	$Options.hide()
	$Buttons/Play.pressed.connect(play)
	$Buttons/Settings.pressed.connect(open_settings)
	$Buttons/Exit.pressed.connect(exit)
	$Options/Back.pressed.connect(close_settings)
	$Options/MusicVolume.value=GameSettings.music_volume
	$Options/Brightness.value=GameSettings.brightness
	$Options/MusicVolume.value_changed.connect(change_music_volume)
	$Options/Brightness.value_changed.connect(change_brightness)
	update_settings_labels()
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
	GameSettings.save_settings()
	$Options/ControlsText.hide()
	$Options/ControlsButton.text="Show Controls"
func exit():
	get_tree().quit()
func change_music_volume(value):
	GameSettings.set_music_volume(value)
	update_settings_labels()
func change_brightness(value):
	GameSettings.set_brightness(value)
	update_settings_labels()
func update_settings_labels():
	$Options/MusicLabel.text="Music Volume: %d%%"%GameSettings.music_volume
	$Options/BrightnessLabel.text="Brightness: %d%%"%GameSettings.brightness
func toggle_controls():
	$Options/ControlsText.visible=not $Options/ControlsText.visible
	if $Options/ControlsText.visible:
		$Options/ControlsButton.text="Hide Controls"
	else:
		$Options/ControlsButton.text="Show Controls"
