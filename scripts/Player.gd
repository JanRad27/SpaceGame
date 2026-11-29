extends Spatial

var velocity: Vector3 = Vector3.ZERO
var speed = 5.0
var player: AudioStreamPlayer = AudioStreamPlayer.new()

# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	add_child(player)

func _physics_process(delta):
	if Input.is_action_pressed("Move_Forward"):
		translate(Vector3.FORWARD * speed * delta)
		if not player.playing:
			player.stream = load("res://sounds/footsteps/step_cloth1.ogg")
			player.play()
	elif Input.is_action_pressed("Move_Back"):
		translate(Vector3.BACK * speed * delta)
		if not player.playing:
			player.stream = load("res://sounds/footsteps/step_cloth1.ogg")
			player.play()
	elif Input.is_action_pressed("Move_Left"):
		translate(Vector3.LEFT * speed * delta)
		if not player.playing:
			player.stream = load("res://sounds/footsteps/step_cloth1.ogg")
			player.play()
	elif Input.is_action_pressed("Move_Right"):
		translate(Vector3.RIGHT * speed * delta)
		if not player.playing:
			player.stream = load("res://sounds/footsteps/step_cloth1.ogg")
			player.play()
	else:
		player.stop()


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass
