extends Spatial


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	print('init house')

func switch_home(body):
	print("body enter")
	if body.name == "Player":
		print("body player")
		if get_tree().current_scene.filename == "res://scenes/Earth.tscn":
			Loading.start_load("res://scenes/House.tscn")
			print("Go house")
		else:
			Loading.start_load("res://scenes/Earth.tscn")
			print("Go earth")
# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass
