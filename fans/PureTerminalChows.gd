class_name PureTerminalChows

static var name:String = "一色双龙会"
static var point:int = 64

static func judge(hand:Array):
	# 固定结构：112233 55 778899 且花色相同
	var s = hand[0][1]
	if s == "z": return false
	var target = ["1"+s, "1"+s, "2"+s, "2"+s, "3"+s, "3"+s, "5"+s, "5"+s, "7"+s, "7"+s, "8"+s, "8"+s, "9"+s, "9"+s]
	for i in range(14):
		if hand[i] != target[i]: return false
	return true
