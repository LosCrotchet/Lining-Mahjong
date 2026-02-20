class_name OneVoidedSuit
static var name:String = "缺一门"
static var point:int = 1
static func judge(hand:Array):
	var m = false
	var s = false
	var p = false
	for t in hand:
		var suit = t[1]
		if suit == "m": m = true
		elif suit == "s": s = true
		elif suit == "p": p = true
	return (m and s and not p) or (m and not s and p) or (not m and s and p)
