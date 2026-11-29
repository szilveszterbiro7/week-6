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
var leaf_sound=AudioStreamPlayer.new()
var death_sound=AudioStreamPlayer.new()
var key_sound=AudioStreamPlayer.new()
var jump_sound=AudioStreamPlayer.new()
var land_sound=AudioStreamPlayer.new()

func _ready()->void:
	add_child(leaf_sound)
	leaf_sound.stream=preload("res://Assets/Sounds/leaf.mp3")
	leaf_sound.volume_db=-12
	add_child(death_sound)
	death_sound.stream=preload("res://Assets/Sounds/death.mp3")
	death_sound.volume_db=-12
	add_child(key_sound)
	key_sound.stream=preload("res://Assets/Sounds/key.mp3")
	key_sound.volume_db=-10
	add_child(jump_sound)
	jump_sound.stream=preload("res://Assets/Sounds/jump.mp3")
	jump_sound.volume_db=-12
	jumped.connect(jump_sound.play)
	add_child(land_sound)
	land_sound.stream=preload("res://Assets/Sounds/land.mp3")
	land_sound.volume_db=-6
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
	var was_in_air=not is_on_floor()
	move_and_slide()
	if was_in_air and is_on_floor():
		land_sound.play()
	var leaf_open=gliding and not is_on_floor()
	if leaf_open and not leaf.visible:
		leaf_sound.play()
	leaf.visible=leaf_open
	if global_position.y>2000:
		die()
	elif Input.is_action_just_pressed("restart"):
		respawn()
func respawn():
	global_position=spawn_position
	velocity=Vector2.ZERO
	leaf.hide()
func die():
	leaf_sound.stop()
	death_sound.play()
	respawn()
func collect_key():
	has_key=true
	key_sound.play()
