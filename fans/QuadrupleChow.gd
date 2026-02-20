class_name QuadrupleChow

static var name:String = "一色四同顺"
static var point:int = 48

static func judge(hand:Array):
	# 结构：(ABC)*4 + DD
	# 排序后应为：AA BB CC AA BB CC... 或 AAAA BBBB CCCC DD
	# 这里使用统计法：必须有一种花色的1,2,3(或2,3,4等)各有4张，剩下的一对是雀头
	var counts = {}
	for t in hand: counts[t] = counts.get(t, 0) + 1
	for t in counts:
		if counts[t] == 4:
			var v = int(t[0])
			var s = t[1]
			if s != "z" and v <= 7:
				if counts.get(str(v+1)+s) == 4 and counts.get(str(v+2)+s) == 4:
					return true
	return false
