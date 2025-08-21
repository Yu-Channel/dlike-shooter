extends Node2D

# 武器によって詰められる弾薬を制限したほうがよさそうだけど、
# おバカな感じにしたいので制限なし

# 武器の能力
@export var weapon_parameter = {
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

# 弾の能力
@export var bullet_parameter = {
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

func _ready() -> void:
	SignalManager.status_update.connect(_status_update)

# 装備やバフ・デバフの更新で使用
func _status_update() -> void:
	weapon_update()
	buff_update()

func weapon_update() -> void:
	pass

func buff_update() -> void:
	pass
