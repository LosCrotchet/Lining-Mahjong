class_name FourShiftedChows

static var name:String = "一色四步高"
static var point:int = 32

static func judge(hand: Array) -> bool:
	# 遍历三种花色
	for s in ["m", "s", "p"]:
		# 四步高步长可能是 1 或 2
		for step in [1, 2]:
			# 遍历起始位置
			# 如果step=1, 起始最高为4 (4,5,6,7)；如果step=2, 起始最高为1 (1,3,5,7)
			var max_start = 9 - (3 * step) 
			for start in range(1, max_start + 1):
				var temp_hand = hand.duplicate()
				var required_chows = []
				for i in range(4):
					var v = start + (i * step)
					required_chows.append_array([str(v)+s, str(v+1)+s, str(v+2)+s])
				
				# 检查手牌是否包含这4个顺子
				if _remove_tiles(temp_hand, required_chows):
					# 剩下的2张牌必须是雀头
					if temp_hand.size() == 2 and temp_hand[0] == temp_hand[1]:
						return true
	return false

# 辅助函数：从手牌中移除特定集合，若不完全包含则返回false
static func _remove_tiles(current_hand: Array, tiles_to_remove: Array) -> bool:
	for t in tiles_to_remove:
		var idx = current_hand.find(t)
		if idx == -1: return false
		current_hand.remove_at(idx)
	return true
