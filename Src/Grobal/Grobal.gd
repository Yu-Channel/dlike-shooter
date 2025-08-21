extends Node

## デバッグ用
var debug: float
var debug2: Vector2
var debug3

## 初期化 (main.gd 開始処理)
# ウィンドウサイズ
var screen_width: int = 0
var screen_height: int = 0

## システム
var survival_time = 0

## プレイヤー関連
var player_alive: bool = false
var player_pos: Vector2 = Vector2.ZERO
var player_hp = 100
var player_attack_power = 30
var player_bullet_number = 3

## 関数 ==============================================
func even_number(_num: int) -> bool:
	var even = false
	if _num % 2 == 0:
		even = true
	return even
