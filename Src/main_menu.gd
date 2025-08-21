extends Control

func _ready() -> void:
	# ver4.2 -> 4.4.x にアップデートしたときカーソルが画面外にでなくなったため変更
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
#	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

# パッドの操作(仮)
func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("pad_input_start"):
		GameManager.load_scene_game()
	if Input.is_action_just_pressed("pad_input_exit"):
		get_tree().quit()

func _on_button_pressed() -> void:
	GameManager.load_scene_game()

func _on_exit_button_pressed() -> void:
	get_tree().quit()
