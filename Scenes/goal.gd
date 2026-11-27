extends Area2D


func _ready():
	$Message.hide()
	body_entered.connect(_on_body_entered)
func _on_body_entered(body):
	if body.name=="Player":
		$ColorRect.hide()
		$Message.show()
