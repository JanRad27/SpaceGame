extends Node

var money: int = 100
var rocket_fuel: int = 0
var player_rotateable: bool = false
var pauser_scene = preload("res://scenes/PauseManager.tscn")
var pauser

# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	pauser = pauser_scene.instance()
	
	add_child(pauser)


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass
