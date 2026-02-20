class_name PureTripleChow

static var name:String = "一色三同顺"
static var point:int = 24

static func judge(hand:Array):
	var counts = {}
	for t in hand: counts[t] = counts.get(t, 0) + 1
	for t in counts:
		if counts[t] >= 3:
			var v = int(t[0])
			var s = t[1]
			if s != "z" and v <= 7:
				if counts.get(str(v+1)+s, 0) >= 3 and counts.get(str(v+2)+s, 0) >= 3:
					return true
	return false
