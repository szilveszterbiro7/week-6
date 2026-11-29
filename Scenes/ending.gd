extends Control


func _ready():
	$PlayAgain.hide()
	$MainMenu.hide()
	$Exit.hide()
	$Player.jumped.connect(_on_final_jump, CONNECT_ONE_SHOT)
	$PlayAgain.pressed.connect(play_again)
	$MainMenu.pressed.connect(open_main_menu)
	$Exit.pressed.connect(exit)
func _on_final_jump():
	if Input.is_action_just_pressed("jump"):
		$Message.text="The last leaf has found its way home.\nThank you for playing!"
		$PlayAgain.show()
		$MainMenu.show()
		$Exit.show()
func play_again():
	get_tree().change_scene_to_file("res://Scenes/level1.tscn")
func open_main_menu():
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
func exit():
	get_tree().quit()
