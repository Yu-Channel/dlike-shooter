extends Area2D


## シーン呼び出し
# プレイヤー用の弾
const Scene_Bullet_pattern_000 = preload("res://Src/Bullet_pattern_000.tscn")

## メンバ変数 ----------------------------------------------------------------
## キャラクターデータ
@export var character_parameter = {
	"Level": 0,				# 経験値の計算に使用
	"Experience": 0,		# 現在経験値
	"Skill_point": 0,		# スキルポイントの残数の管理
	"HP": 100,				# ◆HP
	"Stamina": 0,			# スタミナ(実装はしないかも？
	"Mana": 0,				# サブの攻撃手段に必要
	"Movement_speed": 100	# ◆移動速度
}

# スキルは習得レベルを実装予定なので数字でレベル管理
@export var Character_skills = {
	"dummy_skill": 0,
}

# 武器の能力は銃と弾から
@export var main_attack_parameter = {
	"Weapon_type": 0,			# 武器の種類
	"Bullet_type": 0,			# 弾の種類
	"Damage": 0,				# 1発あたりのダメージ
	"Number_of_bullets": 1,		# 1ショットあたりの弾数
	"barrage": 1,				# 1ショットあたりの連射数
	"Attack_speed": 100.0,		# 次に攻撃できるまでの時間(%) float
	"Grouping": 100,			# 集弾率(%)
	"Reload_type": 0,			# リロードの種類(0=なし/1=マガジン交換/2=単発/3=オートチャージ)
	"Reload_time": 1,			# リロード時間
	"Bullet_speed": 0,			# 弾速
	"Power_attenuation": 0,		# 威力減衰
	"Speed_attenuation": 0,		# 速度減衰
	"Firing_range": 0,			# 射程
	"Penetration": 0,			# 貫通率(%)
	"Critical_rate": 0,			# クリティカル率(%)
	"Critical_multipier": 100,	# クリティカル倍率(%)
	"Multi_shots": 100			# マルチショット(%)
}

@export var movement_speed = 200
@export var cooldawn: float = 0

## 変数

## 初期化 ===================================================
func _ready() -> void:
	# debug 衝突判定のシグナル
	SignalManager.on_player_hit.connect(_on_player_hit) # test
	
	# 衝突判定を"Player"グループに登録
	add_to_group("Player")
	
	# プレイヤーの能力値を初期化
	Grobal.player_hp = 100
	$ProgressBar.value = Grobal.player_hp

## 毎フレーム処理 =============================================
func _process(delta: float) -> void:
	# 移動に関する入力処理
	chracter_move(delta)
	player_on_screen()
	Grobal.player_pos.x = position.x
	Grobal.player_pos.y = position.y
	
	# 攻撃に関する入力処理
	cooldawn -= delta
	if cooldawn <= 0:
		cooldawn = -1
	player_attack()
	

### =========================================================
## 画面外に言った場合の処理
func player_on_screen() -> void:
	if position.x <= 0:
		position.x = 0
	if position.x >= Grobal.screen_width:
		position.x = Grobal.screen_width
	if position.y <= 0:
		position.y = 0
	if position.y >= Grobal.screen_height:
		position.y = Grobal.screen_height
	

## キャラクターの移動
func chracter_move(delta: float) -> void:
	# 入力の初期化
	var input_vector2: Vector2 = Vector2.ZERO
	
	if GameManager.game_pad_flag == false:
		if Input.is_action_pressed("input_up"):# or Input.is_action_pressed("pad_input_up"):
			input_vector2.y -= 1
		if Input.is_action_pressed("input_down"):# or Input.is_action_pressed("pad_input_down"):
			input_vector2.y += 1
		if Input.is_action_pressed("input_right"):# or Input.is_action_pressed("pad_input_right"):
			input_vector2.x += 1
		if Input.is_action_pressed("input_left"):#or Input.is_action_pressed("pad_input_left"):
			input_vector2.x -= 1
	
	if GameManager.game_pad_flag == true:
		input_vector2.x = GameManager.pad_left_axis[0]
		input_vector2.y = GameManager.pad_left_axis[1]
	
	# 入力に対する移動距離と速度を計算
	position += input_vector2.normalized() * movement_speed * delta
	

### =========================================================
## 攻撃の処理--------------------------------------------------
func player_attack() -> void:
	# 左クリックで弾を種類を生成
	if cooldawn <= 0:
		if Input.is_action_pressed("input_attack") or Input.is_action_pressed("pad_input_attack"):
			cooldawn = 1
			var instance = Scene_Bullet_pattern_000.instantiate()
			instance.position = position
			instance.player_flag = 1
			instance.number = 5
			instance.degree = 5
			instance.speed = 500
			instance.direction = bullet_direction()
			get_parent().get_parent().find_child("Layer_Player_Bullet").add_child(instance, true)

### =========================================================
## プレイヤーのダメージヒット&処理 グローバルシグナル
func _on_player_hit() -> void:
	# プレイヤーへのダメージ処理
	player_hp_calc()

## HPの増減処理
func player_hp_calc() -> void:
	# HPの減算処理
	Grobal.player_hp -= 10
	$ProgressBar.value = Grobal.player_hp
	
	# HPが0以下になったら消滅
	if Grobal.player_hp <= 0:
		player_dead()
	

func player_dead() -> void:
	Grobal.player_alive = false
	queue_free()

### =========================================================
## 判定に触れた時の処理
func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("Enemy_bullet"):
		SignalManager.on_player_hit.emit()
		area.queue_free()
	
	if area.is_in_group("Enemy"):
		push_back(area)
	

## 衝突押し返し処理
func push_back(_area: Area2D) -> void:
	var _target_pos: Vector2 = _area.position
	var _difference_pos = (_target_pos - position).normalized()
	
	# 30 は押し返し距離 -> 後ほど数値を変数に変更予定
	position += _difference_pos * 30 * -1

## 弾幕の向きの計算 引き継ぎに使用
func bullet_direction() -> Vector2:
	var _direction: Vector2 = Vector2.ZERO
	
	if GameManager.game_pad_flag == false:
		_direction = get_global_mouse_position()
	
	if GameManager.game_pad_flag == true:
		var _right_axis: Vector2
		_right_axis.x = Grobal.player_pos.x + GameManager.actual_pad_right_axis[0]
		_right_axis.y = Grobal.player_pos.y + GameManager.actual_pad_right_axis[1]
		_direction = _right_axis
	
	return _direction
