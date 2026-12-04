extends Control


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

func start_load(scene):
	get_tree().change_scene("res://scenes/Loading.tscn")
	yield(get_tree(), "idle_frame")
	yield(get_tree(), "idle_frame")
	
	var new_scene = load(scene)
	
	get_tree().change_scene_to(new_scene)
# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass
