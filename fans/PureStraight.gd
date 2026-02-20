class_name PureStraight

static var name:String = "清龙"
static var point:int = 16

static func judge(hand:Array):
	var suits = ["m", "s", "p"]
	for s in suits:
		var target = ["1"+s, "2"+s, "3"+s, "4"+s, "5"+s, "6"+s, "7"+s, "8"+s, "9"+s]
		var temp_hand = hand.duplicate()
		var can_remove = true
		for t in target:
			var idx = temp_hand.find(t)
			if idx == -1:
				can_remove = false
				break
			temp_hand.remove_at(idx)
		
		# 如果能扣除1-9，检查剩下的5张牌是否满足 1副牌+1雀头
		if can_remove and _is_valid_5_tiles(temp_hand):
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
