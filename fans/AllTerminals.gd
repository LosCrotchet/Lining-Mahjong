class_name AllTerminals
static var name = "清幺九" # 也就是全幺九（不含字牌）
static var point = 64
# 只有1和9的序数牌，没有字牌
static func judge(hand: Array) -> bool:
	for tile in hand:
		if tile[1] == 'z': return false
		if tile[0] != '1' and tile[0] != '9': return false
	return true
