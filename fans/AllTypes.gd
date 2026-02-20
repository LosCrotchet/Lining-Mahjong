class_name AllTypes
static var name:String = "五门齐"
static var point:int = 6

static func judge(hand:Array):
	var has_m = false; var has_s = false; var has_p = false
	var has_wind = false; var has_dragon = false
	for t in hand:
		var s = t.substr(1,1)
		var v = t[0].to_int()
		if s == "m": has_m = true
		elif s == "s": has_s = true
		elif s == "p": has_p = true
		elif s == "z":
			if v <= 4: has_wind = true
			else: has_dragon = true
	return has_m and has_s and has_p and has_wind and has_dragon
