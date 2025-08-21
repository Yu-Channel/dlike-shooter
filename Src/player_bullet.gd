extends Area2D

# 定数
@export var speed = 100
# 変数
var velocity = Vector2()

func _ready() -> void:
	# 衝突判定グループ登録
	add_to_group("Player_bullet")

func _process(delta: float) -> void:
	# 弾の移動処理
	velocity = transform.x * speed
	position += velocity * delta

func _on_area_exited(area: Area2D) -> void:
	# 画面外に出たら消す
	if area.is_in_group("Bullet_Area"):
		queue_free()
