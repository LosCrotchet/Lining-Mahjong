class_name MiddleTiles
static var name = "全中"
static var point = 24
# 只有 4 5 6
static func judge(hand: Array) -> bool:
	for tile in hand:
		if tile[1] == 'z': return false
		var val = int(tile[0])
		if val < 4 or val > 6: return false
	return true
