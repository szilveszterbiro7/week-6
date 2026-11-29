extends CanvasLayer


func _ready():
	hide()
	$Buttons/Resume.pressed.connect(resume_game)
	$Buttons/MainMenu.pressed.connect(back_to_menu)
func _input(event):
	if event.is_action_pressed("ui_cancel"):
		get_viewport().set_input_as_handled()
		if get_tree().paused:
			resume_game()
		else:
			get_tree().paused=true
			show()
			$Buttons/Resume.grab_focus()
func resume_game():
	hide()
	get_tree().paused=false
func back_to_menu():
	get_tree().paused=false
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
