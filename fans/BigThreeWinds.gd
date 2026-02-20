class_name BigThreeWinds

static var name:String = "三风刻"
static var point:int = 12

static func judge(hand:Array):
	var wind_pungs = 0
	for i in range(1, 5): # 1z, 2z, 3z, 4z
		var tile = str(i) + "z"
		var count = 0
		for t in hand:
			if t == tile: count += 1
		if count >= 3:
			wind_pungs += 1
	return wind_pungs >= 3
