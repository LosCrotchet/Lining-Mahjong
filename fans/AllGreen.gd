class_name AllGreen
static var name = "绿一色"
static var point = 88
# 只包含 23468s 和 6z(发财)
static func judge(hand: Array) -> bool:
	# 绿一色集合
	var green_set = ["2s", "3s", "4s", "6s", "8s", "6z"]
	for tile in hand:
		if tile not in green_set:
			return false
	return true
