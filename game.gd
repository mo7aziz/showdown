extends Node2D

var world

func _ready() -> void:
	start_world()


func start_world(): 
	var world_ob = load("res://world.tscn")
	world = world_ob.instantiate()
	world.restart_req.connect(restart)
	add_child(world)

func restart():
	world.queue_free()
	start_world()
