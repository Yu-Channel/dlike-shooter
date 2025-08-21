extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if GameManager.game_pad_flag == true:
		var right_axis: Vector2
		right_axis.x = Grobal.player_pos.x + GameManager.pad_right_axis[0]
		right_axis.y = Grobal.player_pos.y + GameManager.pad_right_axis[1]
		look_at(right_axis)
	
	if GameManager.game_pad_flag == true:
		visible = true
	if GameManager.game_pad_flag == false:
		visible = false
