class_name ThirteenOrphans

static var name:String = "十三幺":
	get:
		return name
	set(s):
		name = s
static var point:int = 88:
	get:
		return point
	set(p):
		point = p

const SUITS = ["m", "s", "p", "z"]

static func judge(hand:Array):
	var cnt = {"1m": 1, "9m": 1, "1s": 1, "9s": 1, "1p": 1, "9p": 1, "1z": 1, "2z": 1, "3z": 1, "4z": 1, "5z": 1, "6z": 1, "7z": 1}
	for i in range(14):
		if hand[i] not in cnt.keys():
			return false
		cnt[hand[i]] -= 1
	if 1 in cnt.values():
		return false
	return true
