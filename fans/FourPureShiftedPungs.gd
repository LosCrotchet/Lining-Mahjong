class_name FourPureShiftedPungs

static var name:String = "一色四节高"
static var point:int = 48

static func judge(hand:Array):
	var counts = {}
	for t in hand: counts[t] = counts.get(t, 0) + 1
	var pungs = []
	for t in counts:
		if counts[t] >= 3: pungs.append(t)
	if pungs.size() < 4: return false
	pungs.sort()
	for i in range(pungs.size() - 3):
		var s1 = pungs[i].substr(1,1)
		var v1 = int(pungs[i].substr(0,1))
		if s1 == "z": continue
		if pungs[i+1] == str(v1+1)+s1 and pungs[i+2] == str(v1+2)+s1 and pungs[i+3] == str(v1+3)+s1:
			return true
	return false
