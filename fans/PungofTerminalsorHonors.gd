class_name PungofTerminalsorHonors
static var name:String = "幺九刻"
static var point:int = 1

static func judge(hand:Array, prevalent:int, seat:int):
	var counts = {}
	var z_lst = [1, 2, 3, 4]
	z_lst.erase(prevalent)
	z_lst.erase(seat)
	var cnt = 0
	var _hand = hand.duplicate()
	for t in hand:
		counts[t] = counts.get(t, 0) + 1
	for t in counts:
		if counts[t] >= 3:
			var v = int(t[0]); var s = t[1]
			if s == "z" and v in z_lst:
				var z_cnt = 0
				for _z in range(1, 8):
					if counts.get(str(_z)+'z', 0) >= 3:
						z_cnt += 1
				if z_cnt > 2:
					# 三风刻及以上不计幺九刻
					continue
			if v == 1 or v == 9:
				var tmp = _hand.duplicate()
				for j in range(3):
					tmp.remove_at(tmp.find(t))
				# 验证扣除该刻子后，剩余11张牌是否满足 3面子+1雀头
				if _is_hu(tmp):
					cnt += 1
					_hand = tmp
	if cnt > 0:
		var s = hand[0][1]
		for i in [1, 1, 1, 2, 3, 4, 5, 6, 7, 8, 9, 9, 9]:
			if counts.get(str(i)+s, 0) == 0:
				return cnt
			counts[str(i)+s] -= 1
		# 九莲宝灯减去一个幺九刻
		cnt -= 1
	return cnt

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
