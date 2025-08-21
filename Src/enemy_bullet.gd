extends Area2D

# 定数
@export var speed = 200

# 変数
var bullet_speed = speed
var velocity = Vector2()
var angle

func _ready() -> void:
	# 衝突判定グループ登録
	add_to_group("Enemy_bullet")
	
func _process(delta: float) -> void:
	# 弾の移動処理
	velocity = transform.x * bullet_speed
	position += velocity * delta
	# 弾の見た目の変更
	scale_wave(delta)
	

func scale_wave(_delta: float) -> void:
	var _wave = 1 + sin(Grobal.survival_time * 5) * 0.2
	Grobal.debug = _wave
	$"ColorRect".scale = Vector2(_wave, _wave)
	

func _on_area_exited(area: Area2D) -> void:
	# 画面外に出たら消す
	if area.is_in_group("Bullet_Area"):
		queue_free()
