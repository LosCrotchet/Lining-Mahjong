class_name OutsideHand
static var name:String = "全带幺"
static var point:int = 4

static func judge(hand:Array):
	return _check_recursive(hand)

static func _check_recursive(tiles: Array) -> bool:
	for i in range(tiles.size() - 1):
		if tiles[i] == tiles[i+1] and (tiles[i][0] in ['1', '9'] or tiles[i][1] == 'z'):
			var rem = tiles.duplicate()
			rem.remove_at(i+1)
			rem.remove_at(i)
			if _check_melds(rem):
				return true
	return false

static func _check_melds(tiles: Array) -> bool:
	if tiles.is_empty(): return true
	var t = tiles[0]; var v = int(t[0]); var s = t[1]
	# 尝试刻子
	if tiles.count(t) >= 3 and (v == 1 or v == 9 or s == 'z'):
		var next = tiles.duplicate()
		for j in range(3): next.remove_at(next.find(t))
		if _check_melds(next): return true
	# 尝试顺子
	for start in [1, 7]:
		var c = [str(start)+s, str(start+1)+s, str(start+2)+s]
		var next = tiles.duplicate(); var possible = true
		for ct in c:
			var idx = next.find(ct)
			if idx == -1:
				possible = false
				break
			next.remove_at(idx)
		if possible and _check_melds(next): return true
	return false
