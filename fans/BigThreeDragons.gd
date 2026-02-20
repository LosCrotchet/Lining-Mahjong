class_name BigThreeDragons
static var name = "大三元"
static var point = 88
# 中发白 (5z-7z) 每个都有3张或以上
static func judge(hand: Array) -> bool:
	var counts = { "5z": 0, "6z": 0, "7z": 0 }
	for tile in hand:
		if tile in counts:
			counts[tile] += 1
	for k in counts:
		if counts[k] < 3: return false
	return true
