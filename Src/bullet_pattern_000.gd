extends Node2D
## 自機狙い(奇数弾/偶数弾)

const Scene_Player_bullet = preload("res://Src/Player_bullet.tscn")
const Scene_Enemy_bullet = preload("res://Src/Enemy_bullet.tscn")

@export var player_flag = 0
@export var number = 1
@export var degree = 5
@export var speed = 250
@export var fire_rate = 0
@export var direction: Vector2 = Vector2.ZERO

func _ready() -> void:
	# プレイヤー側の処理
	if player_flag == 1:
		# 攻撃力を設定 -> 別場所に変更予定
		Grobal.player_attack_power = 30
		
		# 発射の方向の設定
		look_at(direction)
		
		# 弾を生成
		var calc_degree
		for i in range(number):
			# インスタンスの準備
			var instance = Scene_Player_bullet.instantiate()
			
			# 角度・向きの計算
			calc_degree = deg_to_rad( - degree * ((number - 1) / 2))
			# 偶数弾のズレの設定
			if Grobal.even_number(number) == true:
				calc_degree += deg_to_rad( - degree / 2)
			# 順番に角度を変更する
			calc_degree +=  i % number * deg_to_rad(degree)
			
			# 弾幕パラメータの指定
			instance.rotation += calc_degree
			instance.position = get_parent().position
			instance.speed = speed
			# インスタンスを実体化
			add_child(instance, true)
	
	# 敵側の処理
	if player_flag == 0:
		look_at(Grobal.player_pos)
		# 弾を生成
		for i in range(number):
			# インスタンスの準備
			var instance = Scene_Enemy_bullet.instantiate()
			# 弾幕パラメータの指定
			instance.rotation += deg_to_rad( - degree * ((number - 1) / 2)) + i % number * deg_to_rad(degree)
			instance.position = get_parent().position
			instance.speed = speed
			# インスタンスを実体化
			add_child(instance, true)


func _process(delta: float) -> void:
	# 管理している弾幕がすべて消滅したら自身を消去
	if get_child_count() <= 0:
		queue_free()
