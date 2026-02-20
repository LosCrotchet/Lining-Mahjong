class_name ChickenHand

static var name:String = "无番和":
	get:
		return name
	set(s):
		name = s
static var point:int = 64:
	get:
		return point
	set(p):
		point = p

const SUITS = ["m", "s", "p", "z"]

static func judge(hand:Array):
	return true
