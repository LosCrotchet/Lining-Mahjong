class_name TwoDragonsPungs
static var name:String = "双箭刻"
static var point:int = 6

static func judge(hand:Array):
	var count = 0
	for i in [5, 6, 7]:
		if hand.count(str(i)+"z") >= 3: count += 1
	return count == 2
