class_name AllEvenPungs

static var name:String = "全双刻"
static var point:int = 24

static func judge(hand:Array):
	for t in hand:
		var v = int(t[0])
		var s = t[1]
		if s == "z" or v % 2 != 0: return false
	# 还需要满足4刻1对结构，复用四暗刻的统计逻辑
	var counts = {}
	for t in hand:
		counts[t] = counts.get(t, 0) + 1
	var three = 0
	for v in counts.values():
		if v >= 3: three += 1
	return three == 4
