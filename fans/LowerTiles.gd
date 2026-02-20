class_name LowerTiles
static var name = "全小"
static var point = 24
# 只有 1 2 3
static func judge(hand: Array) -> bool:
	for tile in hand:
		if tile[1] == 'z': return false
		if int(tile[0]) > 3: return false
	return true
