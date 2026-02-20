class_name HalfFlush
static var name:String = "混一色"
static var point:int = 6

static func judge(hand:Array):
	var has_z = false
	var suit = ""
	for t in hand:
		var s = t.substr(1,1)
		if s == "z": has_z = true
		else:
			if suit == "": suit = s
			elif suit != s: return false
	return has_z and suit != ""
