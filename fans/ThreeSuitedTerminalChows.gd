class_name ThreeSuitedTerminalChows

static var name:String = "三色双龙会"
static var point:int = 16

static func judge(hand:Array):
	var suits = ["m", "s", "p"]
	var perms = [["m","s","p"], ["m","p","s"], ["s","m","p"], ["s","p","m"], ["p","m","s"], ["p","s","m"]]
	for p in perms:
		var target = [
			"1"+p[0],"2"+p[0],"3"+p[0], "7"+p[0],"8"+p[0],"9"+p[0],
			"1"+p[1],"2"+p[1],"3"+p[1], "7"+p[1],"8"+p[1],"9"+p[1],
			"5"+p[2],"5"+p[2]
		]
		target.sort()
		if hand == target: return true
	return false
