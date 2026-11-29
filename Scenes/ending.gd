extends Control


func _ready():
	$PlayAgain.hide()
	$Player.jumped.connect(_on_final_jump, CONNECT_ONE_SHOT)
	$PlayAgain.pressed.connect(play_again)
func _on_final_jump():
	if Input.is_action_just_pressed("jump"):
		$Message.text="The last leaf has found its way home.\nThank you for playing!"
		$PlayAgain.show()
func play_again():
	get_tree().change_scene_to_file("res://Scenes/level1.tscn")
