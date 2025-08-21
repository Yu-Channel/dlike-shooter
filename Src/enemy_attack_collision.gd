extends Area2D

func _ready() -> void:
	# グループの登録
	add_to_group("Enemy_attack")
	
func _process(delta: float) -> void:
	position.x = get_parent().position.x
	position.y = get_parent().position.y
