extends Node
## 

var game_pad_flag: bool = 0

## シーンチェンジ関連 ==========================================
# 画面切り替えに使うシーン
var Scene_Main_menu: PackedScene = preload("res://Src/Main_menu.tscn")
var Scene_Main: PackedScene = preload("res://Src/Main.tscn")

## シーン切り替え
func load_scene_game() -> void:
	get_tree().change_scene_to_packed(Scene_Main)
	
func load_scene_main() -> void:
	get_tree().change_scene_to_packed(Scene_Main_menu)
	

## ゲームパッド関連 ===============================================
func _process(delta: float) -> void:
	# ゲームパッドのスティックの状態を監視
	input_pad_left_axis()
	input_pad_right_axis()

## 操作デバイスの切り替え
func _input(event: InputEvent) -> void:
	# キーボードの入力があったら True
	var keyboard_input = (
		Input.is_action_pressed("input_up")
		or Input.is_action_pressed("input_down")
		or Input.is_action_pressed("input_right")
		or Input.is_action_pressed("input_left")
	)
	# マウスとキーボードの入力があったらオフ
	if (event is InputEventMouseButton 
		or keyboard_input == true
	):
		game_pad_flag = 0
	# ゲームパッドの入力があったらオン
	if (event is InputEventJoypadButton
		or pad_left_axis[0] != 0
		or pad_right_axis[0] != 0
	):
		game_pad_flag = 1

var pad_left_axis: Vector2
var pad_right_axis: Vector2
var previous_pad_right_axis: Vector2
var actual_pad_right_axis: Vector2

## アナログスティック関連
## 左スティック
func input_pad_left_axis() -> void:
	# 左スティック(移動)入力の取得
	pad_left_axis = Input.get_vector(
		"pad_input_left_axis_left",
		"pad_input_left_axis_right",
		"pad_input_left_axis_up",
		"pad_input_left_axis_down"
	)
	
	# 左スティックの入力がない場合のみ、ハットスイッチの入力を取得
	if pad_left_axis[0] == 0 or pad_left_axis[1] == 0:
		pad_left_axis = Input.get_vector(
			"pad_input_left",
			"pad_input_right",
			"pad_input_up",
			"pad_input_down"
		)

## 右スティック
func input_pad_right_axis() -> void:
	pad_right_axis = Input.get_vector(
		"pad_input_right_axis_left",
		"pad_input_right_axis_right",
		"pad_input_right_axis_up",
		"pad_input_right_axis_down"
	)
	
	# 入力がなくなった場合、向きをリセットしないように
	if pad_right_axis[0] != 0 or pad_right_axis[1] != 0:
		actual_pad_right_axis = pad_right_axis
	
