class_name LittleFourWinds
static var name = "小四喜"
static var point = 64
# 3个风刻 + 1个风对
static func judge(hand: Array) -> bool:
	var counts = { "1z": 0, "2z": 0, "3z": 0, "4z": 0 }
	for tile in hand:
		if tile in counts: counts[tile] += 1
		
	var three_count = 0
	var two_count = 0
	
	for k in counts:
		if counts[k] >= 3: three_count += 1
		elif counts[k] == 2: two_count += 1
	
	# 小四喜必须是：3个>=3张，1个=2张
	# 注意：如果4个都>=3张，那是大四喜，这里需要根据优先级返回，
	# 但作为独立判断函数，符合小四喜定义的逻辑包含大四喜的子集，
	# 通常由上层计分器处理最大值，或者这里严格卡死 counts[k]==2
	return three_count == 3 and two_count == 1
