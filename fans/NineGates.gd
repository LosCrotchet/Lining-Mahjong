class_name NineGates
static var name = "九莲宝灯"
static var point = 88
# 门清状态下（这里假设传入的手牌是纯手牌），同花色，1和9各>=3张，2-8各>=1张
# 且必须是和牌型（由3x4+2算法保证，这里只查形状）
static func judge(hand: Array) -> bool:
	var suit = hand[0][1] # 取第一张牌花色
	if suit == 'z': return false # 字牌无九莲
	
	var counts = {}
	for i in range(1, 10): counts[i] = 0
	
	for tile in hand:
		if tile[1] != suit: return false # 必须清一色
		counts[int(tile[0])] += 1
		
	if counts[1] < 3: return false
	if counts[9] < 3: return false
	for i in range(2, 9):
		if counts[i] < 1: return false
	return true
