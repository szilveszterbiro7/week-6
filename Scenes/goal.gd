extends Area2D

@export var next_level: PackedScene

var completed=false

func _ready():
	$Message.hide()
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
func _on_body_entered(body):
	if body.name=="Player" and not completed:
		if body.has_key:
			completed=true
			$ColorRect.hide()
			$Message.text="Level Complete!"
			if next_level:
				get_tree().call_deferred("change_scene_to_packed", next_level)
				return
		else:
			$Message.text="Find the key first!"
		$Message.show()
func _on_body_exited(body):
	if body.name=="Player" and not completed:
		$Message.hide()
