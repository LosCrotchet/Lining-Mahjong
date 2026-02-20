class_name AllFives

static var name:String = "全带五"
static var point:int = 16

static func judge(hand:Array):
	# 预筛选：如果手牌里有字牌或不包含3,4,5,6,7的牌，直接返回
	for t in hand:
		if t.substr(1,1) == "z" or not t[0] in "34567": return false
	return _check_recursive(hand)

static func _check_recursive(tiles: Array) -> bool:
	if tiles.is_empty(): return true
	# 这里的逻辑假设输入的tiles已经过和牌型基本校验
	# 必须尝试所有可能的拆解（因为555既可以是刻子也可以是三个顺子的部分）
	for i in range(tiles.size() - 1):
		if tiles[i] == tiles[i+1] and tiles[i][0] == "5":
			var rem = tiles.duplicate()
			rem.remove_at(i+1); rem.remove_at(i)
			if _check_melds(rem): return true
	return false

static func _check_melds(tiles: Array) -> bool:
	if tiles.is_empty(): return true
	var t = tiles[0]; var v = int(t[0]); var s = t.substr(1,1)
	# 尝试刻子 (只能是555)
	if tiles.count(t) >= 3 and v == 5:
		var next = tiles.duplicate()
		for j in range(3): next.remove_at(next.find(t))
		if _check_melds(next): return true
	# 尝试顺子 (必须包含5，即345, 456, 567)
	for start in [v-2, v-1, v]:
		if start >= 3 and start <= 5: # 顺子起始位只能是3,4,5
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
