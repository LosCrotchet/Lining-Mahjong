class_name FourConcealedPungs

static var name: String = "四暗刻"
static var point: int = 64

static func judge(hand:Array):
	# 逻辑：必须是 A AA BBB CCC DDD EEE 这种结构（不计顺序）
	# 在已排序的情况下，如果是4刻1对，只有两种可能：
	# 1. 雀头在开头：AA BBB CCC DDD EEE
	# 2. 雀头在末尾或其他位置。
	# 最简单的方法：统计每种牌的数量，必须有4个3张，1个2张。
	var counts = {}
	for tile in hand:
		counts[tile] = counts.get(tile, 0) + 1
	var three_count = 0
	var two_count = 0
	for val in counts.values():
		if val == 3: three_count += 1
		elif val == 2: two_count += 1
	return three_count == 4 and two_count == 1
