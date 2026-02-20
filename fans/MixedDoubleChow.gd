class_name MixedDoubleChow
static var name:String = "喜相逢"
static var point:int = 1

static func judge(hand:Array):
	var suits = ["m", "s", "p"]
	for v in range(1, 8):
		for i in range(3):
			for j in range(i + 1, 3):
				var s1 = suits[i]; var s2 = suits[j]
				var c1 = [str(v)+s1, str(v+1)+s1, str(v+2)+s1]
				var c2 = [str(v)+s2, str(v+1)+s2, str(v+2)+s2]
				var tmp = hand.duplicate()
				var possible = true
				for t in c1 + c2:
					var idx = tmp.find(t)
					if idx == -1: possible = false; break
					tmp.remove_at(idx)
				if possible and _is_hu(tmp):
					if _is_rest_MixedDoubleChow(tmp):
						return 2
					return 1
	return 0

static func _is_rest_MixedDoubleChow(tiles: Array):
	for p in range(tiles.size()-1):
		if tiles[p] == tiles[p+1]:
			var rem = tiles.duplicate()
			rem.remove_at(p+1)
			rem.remove_at(p)
			var suits = ["m", "s", "p"]
			for v in range(1, 8):
				for i in range(3):
					for j in range(i + 1, 3):
						var s1 = suits[i]; var s2 = suits[j]
						var c1 = [str(v)+s1, str(v+1)+s1, str(v+2)+s1]
						var c2 = [str(v)+s2, str(v+1)+s2, str(v+2)+s2]
						var tmp = rem.duplicate()
						var possible = true
						for t in c1 + c2:
							var idx = tmp.find(t)
							if idx == -1:
								possible = false
								break
							tmp.remove_at(idx)
						if possible:
							return true
	return false

static func _is_hu(tiles: Array) -> bool:
	if tiles.size() == 0: return true
	if tiles.size() % 3 == 2:
		for i in range(tiles.size() - 1):
			if tiles[i] == tiles[i+1]:
				var rem = tiles.duplicate()
				rem.remove_at(i+1); rem.remove_at(i)
				if _is_hu(rem): return true
		return false
	var t = tiles[0]; var v = int(t[0]); var s = t.substr(1,1)
	if tiles.count(t) >= 3:
		var rem = tiles.duplicate()
		for j in range(3): rem.remove_at(rem.find(t))
		if _is_hu(rem): return true
	if s != "z" and v <= 7:
		var t1 = str(v+1)+s; var t2 = str(v+2)+s
		if tiles.has(t1) and tiles.has(t2):
			var rem = tiles.duplicate()
			rem.remove_at(rem.find(t)); rem.remove_at(rem.find(t1)); rem.remove_at(rem.find(t2))
			if _is_hu(rem): return true
	return false
