extends Node


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

var is_in_menu: bool = false

func menu():
	toggle_menu()
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	Loading.start_load("res://scenes/Menu.tscn")

# Используем _input вместо _process, чтобы нажатие срабатывало 1 раз, а не каждый кадр
func _input(event):
	if event.is_action_pressed("Menu"):
		toggle_menu()

# Отдельная функция, которая переключает состояние меню
func toggle_menu():
	if get_tree().current_scene.filename in ["res://scenes/Menu.tscn", "res://scenes/Loading.tscn"]:
		return
		
	is_in_menu = !is_in_menu # Меняем true на false и наоборот
	
	if is_in_menu:
		$VBoxContainer.show()
		$ColorRect.show()
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		Global.player_rotateable = false
	else:
		$VBoxContainer.hide()
		$ColorRect.hide()
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
		Global.player_rotateable = true

# Теперь кнопка «Вернуться в игру» просто вызывает переключение
func back_game():
	if is_in_menu:
		toggle_menu()


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass
