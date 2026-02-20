class_name MixedShiftedChows
static var name:String = "三色三步高"
static var point:int = 6

static func judge(hand:Array):
	for v in range(1, 7):
		var perms = [["m","s","p"], ["m","p","s"], ["s","m","p"], ["s","p","m"], ["p","m","s"], ["p","s","m"]]
		for p in perms:
			var target = [str(v)+p[0], str(v+1)+p[0], str(v+2)+p[0], str(v+1)+p[1], str(v+2)+p[1], str(v+3)+p[1], str(v+2)+p[2], str(v+3)+p[2], str(v+4)+p[2]]
			if _check_and_hu(hand, target): return true
	return false

static func _check_and_hu(hand, target):
	var temp = hand.duplicate()
	for t in target:
		var idx = temp.find(t)
		if idx == -1: return false
		temp.remove_at(idx)
	return _is_valid_5_tiles(temp)

# 辅助函数：判断5张牌是否能分解为 1顺/刻 + 1对
static func _is_valid_5_tiles(tiles: Array) -> bool:
	for i in range(tiles.size() - 1):
		if tiles[i] == tiles[i+1]: # 尝试每一对作为雀头
			var rem = tiles.duplicate()
			rem.remove_at(i+1)
			rem.remove_at(i)
			if _is_meld(rem): return true
	return false

# 辅助函数：判断3张牌是否为顺子或刻子
static func _is_meld(tiles: Array) -> bool:
	if tiles[0] == tiles[1] and tiles[1] == tiles[2]: return true # 刻子
	var v0 = int(tiles[0][0]); var s0 = tiles[0].substr(1,1)
	var v1 = int(tiles[1][0]); var s1 = tiles[1].substr(1,1)
	var v2 = int(tiles[2][0]); var s2 = tiles[2].substr(1,1)
	if s0 != "z" and s0 == s1 and s1 == s2:
		if v1 == v0 + 1 and v2 == v1 + 1: return true # 顺子
	return false
