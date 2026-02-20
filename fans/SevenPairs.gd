class_name SevenPairs

static var name:String = "七对":
	get:
		return name
	set(s):
		name = s
static var point:int = 24:
	get:
		return point
	set(p):
		point = p

const SUITS = ["m", "s", "p", "z"]

static func judge(hand:Array):
	for i in range(0, 14, 2):
		if hand[i] != hand[i+1]:
			return false
	return true
