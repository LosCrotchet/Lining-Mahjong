class_name LowerFour
static var name = "小于五"
static var point = 12
# 只有 1 2 3 4
static func judge(hand: Array) -> bool:
	for tile in hand:
		if tile[1] == 'z': return false
		if int(tile[0]) >= 5: return false
	return true
