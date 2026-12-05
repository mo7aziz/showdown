extends Node2D

enum State {Wait, Shoot, Die, Fumble}

signal shot(action)
signal game_over

@export var action_name = "p1_shoot"

var current_state = State.Wait
var is_allowed_to_shoot = false

func _process(delta: float) -> void:
	if current_state == State.Wait and Input.is_action_just_pressed(action_name):
		if is_allowed_to_shoot:
			shoot()
		else :
			fumble()

func wait():
	current_state = State.Wait
	$AnimationPlayer.play("idle")
	$Button.visible = true

func shoot():
	current_state = State.Shoot
	$AnimationPlayer.play("shoot")
	$Button.visible = false
	$AudioStreamPlayer.play()
	shot.emit(action_name)
	
func fumble():
	current_state = State.Fumble
	$AnimationPlayer.play("fumble")
	$Button.visible = false
	
func kill():
	current_state = State.Die
	$AnimationPlayer.play("die")
	$Button.visible = false

func holster():
	$AnimationPlayer.play("holster")
	$Label.visible = true
	game_over.emit()
