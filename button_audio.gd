extends AudioStreamPlayer


func _ready():
	process_mode=Node.PROCESS_MODE_ALWAYS
	stream=preload("res://Assets/Sounds/button.mp3")
	volume_db=-12
	get_tree().node_added.connect(_on_node_added)
	connect_existing_buttons.call_deferred()
func _on_node_added(node):
	if node is Button and not node.pressed.is_connected(play_click):
		node.pressed.connect(play_click)
func play_click():
	play()
func connect_existing_buttons():
	for button in get_tree().root.find_children("*", "Button",true,false):
		_on_node_added(button)
