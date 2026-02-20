class_name UpperFour
static var name = "大于五"
static var point = 12
# 只有 6 7 8 9
static func judge(hand: Array) -> bool:
	for tile in hand:
		if tile[1] == 'z': return false
		if int(tile[0]) <= 5: return false
	return true
