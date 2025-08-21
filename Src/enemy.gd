extends Area2D

## 呼び出し
#var Scene_Bullet_spawn_timer = preload("res://Src/Enemy_bullet.tscn") 
var Scene_Bullet_pattern_000 = preload("res://Src/Bullet_pattern_000.tscn")

## 変数
@export_category("パラメータ")
@export var hp = 200
@export var speed = 80

@export_category("弾")
## 弾の設定
@export var bullet_type = 0 # 未使用
@export var bullet_number = 3
@export var bullet_degree = 30
@export var bullet_speed = 200
@export var bullet_fire_rate = 0
@export var bullet_delete_timer = 0

var max_hp = hp # hpゲージの処理など割合関連で使用

## 準備
func _ready() -> void:
	# 衝突判定のグループを登録
	add_to_group("Enemy")
	
	# 初期化
	$ProgressBar.value = hp / ( max_hp / 100 )

## フレームごとの処理
func _process(delta: float) -> void:
	# 移動
	target_player_move(delta)

## 移動処理
func target_player_move(_delta: float) -> void:
	## プレイヤーに向かって移動
	# プレイヤーの座標をグローバル変数から代入
	var target_player_pos: Vector2 = Grobal.player_pos
	# 自分からみてプレイヤーの位置の差分を計算
	#  Vectorを1の長さにノーマライズ処理
	var difference_pos = (target_player_pos - position).normalized()
	# 自身の座標に↑でとった差分を加算して移動
	position += difference_pos * _delta * speed
	

## シグナル
func _on_area_entered(area: Area2D) -> void:
	# プレイヤーに衝突した時
	if area.is_in_group("Player"):
		print("衝突:Enemy->Player") # debug
		# プレイヤーにダメージを与える処理のシグナルを送る
		SignalManager.on_player_hit.emit()
		

	# プレイヤーの弾があたった時
	if area.is_in_group("Player_bullet"):
		# 暫定処理、ここは他の攻撃手段が出た場合バグるので処理を治す
		hp -= Grobal.player_attack_power
		$ProgressBar.value = hp / ( max_hp / 100 )
		# あたった弾を消す
		area.queue_free()
		
		if hp <= 0:
			queue_free()
	
	if area.is_in_group("Enemy"):
		push_back(area)

## 衝突処理
func push_back(_area: Area2D) -> void:
	var _target_pos: Vector2 = _area.position
	# 自分からみて対象の位置の差分を計算
	#  Vectorを1の長さにノーマライズ処理
	var _difference_pos = (_target_pos - position).normalized()
	# 自身の座標に↑でとった差分を加算して移動
	position += _difference_pos * 3 * -1
	

func _on_bullet_spawn_timer_timeout() -> void:
	# 時間が経ったら弾を発射
	var instance = Scene_Bullet_pattern_000.instantiate()
	instance.position = position
	instance.number = bullet_number
	instance.degree = bullet_degree
	instance.speed = bullet_speed
	instance.fire_rate = bullet_fire_rate
	# ../../Layer_Enemy_Bullet にノードを生成
	get_parent().get_parent().find_child("Layer_Enemy_Bullet").add_child(instance, true)
