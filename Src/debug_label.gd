extends Label

## デバッグ用のノードです。
### 以下のデバッグフラグをインスペクター(→)で設定してください。

@export var DEBUG_FLAG = 0 # 0=OFF/1以上でデバッグ文の表示

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# debug文字列の表示
	if DEBUG_FLAG >= 1:
		debug_text()
	
## debug*
func debug_text() -> void:
	# フレームごとに初期化
	text = "[Debug]"

	# 汎用デバッグ
	if DEBUG_FLAG == 1:
		text += "\ndebug1=%.3f" % [Grobal.debug]
		#text += "\ncalc_pos=%.3f ,%3f" % [Grobal.debug2.x, Grobal.debug2.y]
	
	# joystickの数値
	if DEBUG_FLAG == 1:
		text += "\nPad flag=%d" % int(GameManager.game_pad_flag)
		text += "\nPad L Axis x=%f" % GameManager.pad_left_axis[0]
		text += "\nPad L Axis y=%f" % GameManager.pad_left_axis[1]
		text += "\nPad R Axis x=%f" % GameManager.pad_right_axis[0]
		text += "\nPad R Axis y=%f" % GameManager.pad_right_axis[1]
		

	# プレイヤーの位置関係を取得
	if DEBUG_FLAG == 501:
		text += "\nPlayer pos=%.2f ,%.2f" % [Grobal.player_pos.x, Grobal.player_pos.y]
	
	# スクリーンサイズ
	if DEBUG_FLAG == 500:
		print("幅：", Grobal.screen_width)
		print("高さ：", Grobal.screen_height)
