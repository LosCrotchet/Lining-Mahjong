class_name TileHog
static var name:String = "四归一"
static var point:int = 2
static func judge(hand:Array):
	var cnt = 0
	var counts = {}
	for t in hand: counts[t] = counts.get(t, 0) + 1
	for v in counts.values():
		if v == 4:
			cnt += 1
	return cnt
