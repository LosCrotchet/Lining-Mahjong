class_name AllSimples
static var name:String = "断幺"
static var point:int = 2
static func judge(hand:Array):
	for t in hand:
		var v = t[0].to_int()
		var s = t.substr(1,1)
		if s == "z" or v == 1 or v == 9: return false
	return true
