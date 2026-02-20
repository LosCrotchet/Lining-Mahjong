class_name PureShiftedPungs

static var name:String = "一色三节高"
static var point:int = 24

static func judge(hand: Array) -> bool:
	var counts = {}
	for t in hand: counts[t] = counts.get(t, 0) + 1
	
	for s in ["m", "s", "p"]:
		for v in range(1, 8): # 起始刻子序数 1-7
			var t1 = str(v) + s
			var t2 = str(v+1) + s
			var t3 = str(v+2) + s
			
			if counts.get(t1, 0) >= 3 and counts.get(t2, 0) >= 3 and counts.get(t3, 0) >= 3:
				# 提取这3个刻子后，检查剩下5张牌是否能组成 1面子+1雀头
				var temp_hand = hand.duplicate()
				_remove_tiles(temp_hand, [t1,t1,t1, t2,t2,t2, t3,t3,t3])
				if _check_5_cards_is_hu(temp_hand):
					return true
	return false

# 辅助函数：检查5张牌是否为 1副(顺/刻) + 1雀头
static func _check_5_cards_is_hu(cards: Array) -> bool:
	for i in range(cards.size()):
		for j in range(i + 1, cards.size()):
			if cards[i] == cards[j]: # 尝试作为雀头
				var remain = cards.duplicate()
				remain.remove_at(j) # 先删后面的防止索引变动
				remain.remove_at(i)
				# 剩下3张必须是刻子或顺子
				if remain[0] == remain[1] and remain[1] == remain[2]: return true
				var v1 = int(remain[0][0])
				var s1 = remain[0][1]
				if s1 != "z" and remain[1] == str(v1+1)+s1 and remain[2] == str(v1+2)+s1:
					return true
	return false

# 辅助函数：从手牌中移除特定集合，若不完全包含则返回false
static func _remove_tiles(current_hand: Array, tiles_to_remove: Array) -> bool:
	for t in tiles_to_remove:
		var idx = current_hand.find(t)
		if idx == -1: return false
		current_hand.remove_at(idx)
	return true
