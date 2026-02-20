class_name UpperTiles

static var name = "全大"
static var point = 24

# 只有 7 8 9
static func judge(hand: Array) -> bool:
	for tile in hand:
		if tile[1] == 'z': return false
		if int(tile[0]) < 7: return false
	return true
