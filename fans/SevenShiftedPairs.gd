class_name SevenShiftedPairs
static var name = "连七对"
static var point = 88
# 基于七对，且七对的数字是连续的，且花色相同
static func judge(hand: Array) -> bool:
	# 先复用七对的逻辑判断是否为七对
	if not SevenPairs.judge(hand):
		return false
	
	# 此时手牌肯定是 aabbccddeeffgg 形式
	# 只需要检查 hand[0], hand[2] ... 之间的关系
	var first_suit = hand[0][1]
	if first_suit == 'z': return false # 字牌不能连七对
	
	var first_val = int(hand[0][0])
	
	# 检查步进
	for i in range(1, 7):
		var current_index = i * 2
		# 检查花色是否一致
		if hand[current_index][1] != first_suit:
			return false
		# 检查数字是否递增
		if int(hand[current_index][0]) != first_val + i:
			return false
			
	return true
