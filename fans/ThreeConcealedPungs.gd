class_name ThreeConcealedPungs

static var name:String = "三暗刻"
static var point:int = 16

static func judge(hand:Array):
	return _get_max_pungs(hand) >= 3

static func _get_max_pungs(hand: Array) -> int:
	var max_p = -1
	for i in range(hand.size() - 1):
		if hand[i] == hand[i+1]:
			var rem = hand.duplicate()
			rem.remove_at(i+1); rem.remove_at(i)
			max_p = max(max_p, _count_pungs_in_melds(rem))
	return max_p

static func _count_pungs_in_melds(tiles: Array) -> int:
	if tiles.is_empty(): return 0
	var res = -100
	var t = tiles[0]
	# 尝试拆刻子
	if tiles.count(t) >= 3:
		var next = tiles.duplicate()
		for j in range(3): next.remove_at(next.find(t))
		var sub = _count_pungs_in_melds(next)
		if sub != -100: res = max(res, 1 + sub)
	# 尝试拆顺子
	if t.substr(1,1) != "z":
		var v = int(t[0]); var s = t.substr(1,1)
		var c = [str(v)+s, str(v+1)+s, str(v+2)+s]
		var next = tiles.duplicate(); var has_c = true
		for ct in c:
			var idx = next.find(ct)
			if idx == -1:
				has_c = false;
				break
			next.remove_at(idx)
		if has_c:
			var sub = _count_pungs_in_melds(next)
			if sub != -100: res = max(res, sub)
	return res
