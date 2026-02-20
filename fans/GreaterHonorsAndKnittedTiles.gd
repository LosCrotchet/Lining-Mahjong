class_name GreaterHonorsAndKnittedTiles

static var name:String = "七星不靠":
	get:
		return name
	set(s):
		name = s
static var point:int = 64:	# 番的分值
	get:
		return point
	set(p):
		point = p

const SUITS = ["m", "s", "p", "z"]

static func judge(hand:Array):
	# 这里实现番种的判断
	var honor = {"1z": 1, "2z": 1, "3z": 1, "4z": 1, "5z": 1, "6z": 1, "7z": 1}
	var number = {"m": -1, "s": -1, "p": -1}
	for i in range(len(hand)):
		var item = hand[i]
		if i < len(hand)-1 and item == hand[i+1]:
			return false
		if item[1] == 'z':
			honor[item] -= 1
			if honor[item] < 0:
				return false
			continue
		if number[item[1]] == -1:
			if int(item[0])%3 in number.values():
				return false
			number[item[1]] = int(item[0])%3
			continue
		if int(item[0])%3 != number[item[1]]:
			return false
	if 1 in honor.values():
		return false
	return true
