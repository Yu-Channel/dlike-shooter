extends Control


# 武器の能力
var weapon_parameter = {
	"Weapon_type": 0,			# 武器の種類
	"Bullet_type": 0,			# 弾の種類
	"Follow": 0,				# キャラクターに追従するか
	"Damage": 0,				# 1発あたりのダメージ
	"Number_of_bullets": 1,		# 1ショットあたりの弾数
	"Barrage": 1,				# 1ショットあたりの連射数
	"Attack_speed": 100.0,		# 次に攻撃できるまでの時間(%) float
	"Grouping": 100.0,			# 集弾率(%)
	"Reload_type": 0,			# リロードの種類(0=なし/1=マガジン交換/2=単発/3=オートチャージ)
	"Reload_time": 1.0,			# リロード時間
	"Bullet_speed": 100.0,		# 弾速
	"Power_attenuation": 0.0,	# 威力減衰
	"Speed_attenuation": 0.0,	# 速度減衰
	"Firing_range": 0,			# 射程
	"Penetration": 0,			# 貫通率(%)
	"Critical_rate": 0,			# クリティカル率(%)
	"Critical_multipier": 100,	# クリティカル倍率(%)
	"Multi_shots": 100			# マルチショット(%)
}

# 武器の能力値の読み込み
func load_weapon(_waepon_parameter) -> void:
	pass

# インベントリの武器データを取得


# インベントリに武器データを格納
