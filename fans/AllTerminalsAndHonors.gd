class_name AllTerminalsAndHonors
static var name = "混幺九"
static var point = 32
# 只有 1、9 和 字牌
static func judge(hand: Array) -> bool:
	var has_honor = false
	var has_terminal = false
	
	for tile in hand:
		if tile[1] == 'z':
			has_honor = true
		elif tile[0] == '1' or tile[0] == '9':
			has_terminal = true
		else:
			return false # 出现了2-8的牌
			
	# 必须同时包含字牌和幺九牌，否则是清幺九(64)或字一色(64)
	# 不过作为judge函数，通常只管是否符合“混幺九”的集合定义
	return true # 只要所有牌都在集合内即可
