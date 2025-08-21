extends Node2D

static var Scene_Player = preload("res://Src/Player.tscn")
static var Scene_Enemy = preload("res://Src/Enemy.tscn")

@onready var Node_Survival_time_Label = $"./UI/Survival_time_Label"

## 初期化処理
func _init() -> void:
	# マウスカーソルを画面外にでないようにする
	Input.set_mouse_mode(Input.MOUSE_MODE_CONFINED)

## 準備処理
func _ready() -> void:
	# ウィンドウサイズを取得
	screen_size()
	
	# 画面外へでた弾を消去するための判定を登録
	$Bullet_Area.add_to_group("Bullet_Area")
	
	Grobal.survival_time = 0
	player_spawn()
	
func _process(delta: float) -> void:
	#if find_child("Layer_Player").find_child("Player") != null:
		# プレイヤーが消滅したらボタン表示
		if Grobal.player_alive == false:
			$"UI/Main_menu_Button".show()
			$"Layer_Timer/Timer_Enemy_spawn".stop()
			
		# 生存時間を計測
		if Grobal.player_alive == true:
			Grobal.survival_time += delta
			Node_Survival_time_Label.text = "%.2f" % Grobal.survival_time
	

## ウィンドウサイズを取得
func screen_size() -> void:
	print("CODE::main.gd::func screen_size()")
	# ウィンドウサイズを取得
	var viewport_rect = get_viewport_rect()
	
	Grobal.screen_width = viewport_rect.size.x
	Grobal.screen_height = viewport_rect.size.y

## プレイヤーを生成
func player_spawn() -> void:
	var instance = Scene_Player.instantiate()
	
	instance.position.x = Grobal.screen_width / 2
	instance.position.y = Grobal.screen_height / 2
	
	$Layer_Player.add_child(instance)
	
	Grobal.player_alive = true

## 敵の生成
func _on_timer_enemy_spawn_timeout() -> void:
	enemy_spawn()
	
	# 経過時間により生成時間短縮
	var _spawn_time = 5 - Grobal.survival_time * 0.02
	if _spawn_time <= 0.1:
		_spawn_time = 0.1
	$"Layer_Timer/Timer_Enemy_spawn".start(_spawn_time)

# 敵キャラクターの出現処理
func enemy_spawn() -> void:
	var rnd_i: int = randi_range(0, 1)
	var rnd: Vector2 = Vector2.ZERO
	
	if rnd_i == 0:
		rnd.x = randf_range(0, Grobal.screen_width)
		if int(rnd.x) % 2 == 1:
			rnd.y = Grobal.screen_height
	else:
		rnd.y = randf_range(0, Grobal.screen_height)
		if int(rnd.y) % 2 == 1:
			rnd.x = Grobal.screen_width
	
	var instance = Scene_Enemy.instantiate()
	instance.position = rnd
	$Layer_Enemy.add_child(instance)
	

# メインメニューに戻る
func _on_main_menu_button_pressed() -> void:
	GameManager.load_scene_main()

func _input(event: InputEvent) -> void:
	if $"UI/Main_menu_Button".is_visible_in_tree() == true:
		if Input.is_action_just_pressed("pad_input_start"):
			GameManager.load_scene_main()
