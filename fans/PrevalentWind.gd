class_name PrevalentWind
static var name:String = "圈风刻"
static var point:int = 2
static func judge(hand:Array, prevalent:int):
	if hand.count(str(prevalent)+"z") >= 3:
		return true
	return false
