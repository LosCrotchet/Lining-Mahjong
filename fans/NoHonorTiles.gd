class_name NoHonorTiles
static var name:String = "无字"
static var point:int = 1
static func judge(hand:Array):
	for t in hand:
		if t.substr(1,1) == "z": return false
	return true
