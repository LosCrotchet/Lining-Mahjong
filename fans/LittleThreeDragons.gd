class_name LittleThreeDragons
static var name = "小三元"
static var point = 64
# 2个箭刻 + 1个箭对
static func judge(hand: Array) -> bool:
	var counts = { "5z": 0, "6z": 0, "7z": 0 }
	for tile in hand:
		if tile in counts: counts[tile] += 1
		
	var three_count = 0
	var two_count = 0
	
	for k in counts:
		if counts[k] >= 3: three_count += 1
		elif counts[k] == 2: two_count += 1
		
	return three_count == 2 and two_count == 1
