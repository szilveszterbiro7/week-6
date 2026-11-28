extends Control


@export var next_level: PackedScene

func _ready():
	for seconds in [3,2,1]:
		$Center/Text/Timer.text="Starting in "+str(seconds)
		await get_tree().create_timer(1.0).timeout
	get_tree().change_scene_to_packed(next_level)
