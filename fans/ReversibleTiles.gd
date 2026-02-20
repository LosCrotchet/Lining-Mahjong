# ReversibleTiles.gd
class_name ReversibleTiles
static var name = "推不倒"
static var point = 8
# 牌面上下对称，包括：
# 筒：1p, 2p, 3p, 4p, 5p, 8p, 9p
# 条：2s, 4s, 5s, 6s, 8s, 9s
# 字：7z (白板)
static func judge(hand: Array) -> bool:
	var reversible_set = [
		"1p", "2p", "3p", "4p", "5p", "8p", "9p",
		"2s", "4s", "5s", "6s", "8s", "9s",
		"7z"
	]
	for tile in hand:
		if tile not in reversible_set:
			return false
	return true
