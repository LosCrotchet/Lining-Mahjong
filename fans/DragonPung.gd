class_name DragonPung
static var name:String = "箭刻"
static var point:int = 2
static func judge(hand:Array):
	for i in [5, 6, 7]:
		if hand.count(str(i)+"z") >= 3: return true
	return false
