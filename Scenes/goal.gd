extends Area2D

@export var next_level: PackedScene

var completed=false
var exit_sound=AudioStreamPlayer.new()

func _ready():
	$Message.hide()
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	add_child(exit_sound)
	exit_sound.stream=preload("res://Assets/Sounds/exit.mp3")
	exit_sound.volume_db=-8
func _on_body_entered(body):
	if body.name=="Player" and not completed:
		if body.has_key:
			completed=true
			$ColorRect.hide()
			$Message.text="Level Complete!"
			$Message.show()
			exit_sound.play()
			await exit_sound.finished
			if next_level:
				get_tree().call_deferred("change_scene_to_packed", next_level)
		else:
			$Message.text="Find the key first!"
		$Message.show()
func _on_body_exited(body):
	if body.name=="Player" and not completed:
		$Message.hide()
