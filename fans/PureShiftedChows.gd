class_name PureShiftedChows

static var name:String = "一色三步高"
static var point:int = 16

static func judge(hand:Array):
	var suits = ["m", "s", "p"]
	for s in suits:
		for step in [1, 2]: # 递增1位或2位
			for start in range(1, 10 - 2 * step - 2):
				var target = []
				for i in range(3):
					var v = start + i * step
					target.append_array([str(v)+s, str(v+1)+s, str(v+2)+s])
				
				var temp_hand = hand.duplicate()
				var can_remove = true
				for t in target:
					var idx = temp_hand.find(t)
					if idx == -1:
						can_remove = false
						break
					temp_hand.remove_at(idx)
				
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
