extends KinematicBody

export(int) var speed = 50.0
var player: AudioStreamPlayer = AudioStreamPlayer.new()

func _ready():
	add_child(player)
	Global.player_rotateable = true
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _physics_process(delta):
	var direction = Vector3.ZERO
	
	# Собираем направление с учетом поворота игрока (transform.basis)
	if Input.is_action_pressed("Move_Forward"):
		direction += transform.basis.z
	if Input.is_action_pressed("Move_Back"):
		direction -= transform.basis.z
	if Input.is_action_pressed("Move_Left"):
		direction += transform.basis.x
	if Input.is_action_pressed("Move_Right"):
		direction -= transform.basis.x
		
	direction = direction.normalized()
	
	# Двигаем БЕЗ умножения на delta и указываем Vector3.UP
	move_and_slide(direction * speed, Vector3.UP)
	
	# Звук шагов
	if direction != Vector3.ZERO:
		if not player.playing:
			player.stream = load("res://sounds/footsteps/step_cloth1.ogg")
			player.play()
	else:
		player.stop()

func _input(event):
	if event is InputEventMouseMotion and Global.player_rotateable:
		rotate_y(-event.relative.x * 0.003)
