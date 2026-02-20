class_name KnittedStraight

static var name:String = "组合龙"
static var point:int = 24

static func judge(hand: Array) -> bool:
	var suits = ["m", "s", "p"]
	# 组合龙的3种花色排列组合 (3! = 6种)
	var perms = [
		[0, 1, 2], [0, 2, 1], [1, 0, 2], [1, 2, 0], [2, 0, 1], [2, 1, 0]
	]
	
	for p in perms:
		var s1 = suits[p[0]]
		var s2 = suits[p[1]]
		var s3 = suits[p[2]]
		var required = [
			"1"+s1, "4"+s1, "7"+s1, 
			"2"+s2, "5"+s2, "8"+s2, 
			"3"+s3, "6"+s3, "9"+s3
		]
		
		var temp_hand = hand.duplicate()
		if _remove_tiles(temp_hand, required):
			# 组合龙定义：剩下的5张牌必须组成一个面子（顺子/刻子）和一个雀头
			# 或剩下的牌都是不重复的字牌，则构成全不靠
			if _check_5_cards_is_z(temp_hand) or _check_5_cards_is_hu(temp_hand):
				return true
	return false

# 借用上面的辅助函数进行判断
static func _remove_tiles(current_hand: Array, tiles_to_remove: Array) -> bool:
	for t in tiles_to_remove:
		var idx = current_hand.find(t)
		if idx == -1: return false
		current_hand.remove_at(idx)
	return true

static func _check_5_cards_is_z(cards: Array) -> bool:
	for i in range(len(cards)):
		if cards[i][1] != 'z':
			return false
		if i != len(cards) - 1 and cards[i][0] == cards[i+1][0]:
			return false
	return true

static func _check_5_cards_is_hu(cards: Array) -> bool:
	# (代码逻辑同 PureShiftedPungs 中的实现)
	for i in range(cards.size()):
		for j in range(i + 1, cards.size()):
			if cards[i] == cards[j]:
				var remain = cards.duplicate()
				remain.remove_at(j)
				remain.remove_at(i)
				if remain[0] == remain[1] and remain[1] == remain[2]: return true
				var v1 = int(remain[0].substr(0,1))
				var s1 = remain[0].substr(1,1)
				if s1 != "z" and remain[1] == str(v1+1)+s1 and remain[2] == str(v1+2)+s1:
					return true
	return false
