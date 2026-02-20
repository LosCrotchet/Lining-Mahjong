class_name FullFlush

static var name = "清一色"
static var point = 24

static func judge(hand: Array) -> bool:
	var suit = hand[0][1]
	if suit == 'z': return false # 字一色不是清一色
	for tile in hand:
		if tile[1] != suit: return false
	return true
