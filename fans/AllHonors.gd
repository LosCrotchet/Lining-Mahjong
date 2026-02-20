class_name AllHonors
static var name = "字一色"
static var point = 64
static func judge(hand: Array) -> bool:
	for tile in hand:
		if tile[1] != 'z': return false
	return true
