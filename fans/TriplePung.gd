class_name TriplePung

static var name:String = "三同刻"
static var point:int = 16

static func judge(hand:Array):
	var counts = {}
	for t in hand: counts[t] = counts.get(t, 0) + 1
	for i in range(1, 10):
		if counts.get(str(i)+"m", 0) >= 3 and counts.get(str(i)+"s", 0) >= 3 and counts.get(str(i)+"p", 0) >= 3:
			var rem = hand.duplicate()
			for j in range(13, -1, -1):
				if rem[j][0] == str(i) and rem[j][1] != 'z':
					rem.remove_at(j)
			if _is_valid_5_tiles(rem):
				return true
	return false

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
