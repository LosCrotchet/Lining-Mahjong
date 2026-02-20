class_name SeatWind
static var name:String = "门风刻"
static var point:int = 2
static func judge(hand:Array, seat:int):
	if hand.count(str(seat)+"z") >= 3:
		return true
	return false
