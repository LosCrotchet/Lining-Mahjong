class_name BigFourWinds
static var name = "大四喜":
	get:
		return name
	set(s):
		name = s
static var point:int = 88:
	get:
		return point
	set(p):
		point = p

# 东南西北 (1z-4z) 每个都有3张
static func judge(hand: Array) -> bool:
	var counts = { "1z": 0, "2z": 0, "3z": 0, "4z": 0 }
	for tile in hand:
		if tile in counts:
			counts[tile] += 1
	for k in counts:
		if counts[k] != 3: return false
	return true
