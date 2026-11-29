extends CharacterBody2D

signal jumped

@export var move_speed:=220
@export var jump_speed:=400
@export var gravity:=1100
@export var glide_fall_speed:=65

@onready var leaf: TextureRect=$Leaf
@onready var spawn_position:=global_position

var has_key=false
var in_wind=false

func _ready()->void:
	leaf.hide()
func _physics_process(delta):
	var direction:=Input.get_axis("left","right")
	velocity.x=direction*move_speed
	if is_on_floor() and Input.is_action_just_pressed("jump"):
		velocity.y=-jump_speed
		jumped.emit()
	else:
		velocity.y+=gravity*delta
	var leaf_held=Input.is_action_pressed("jump")
	var gliding:=not is_on_floor() and leaf_held and (velocity.y>0 or in_wind)
	if gliding:
		if in_wind:
			velocity.y=-220
		else:
			velocity.y=minf(velocity.y, glide_fall_speed)
	move_and_slide()
	leaf.visible=gliding and not is_on_floor()
	if global_position.y>2000 or Input.is_action_just_pressed("restart"):
		respawn()
func respawn():
	global_position=spawn_position
	velocity=Vector2.ZERO
	leaf.hide()
	
