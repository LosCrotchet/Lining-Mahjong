class_name GameManager extends Node

# 玩家与游戏数据
static var score: int = 0
static var prevalent_wind = 1
static var seat_wind = 1
static var game_round = 0
static var max_win_fan = 0

const MAP_SIZE = 14

# 目标分为场风目标与自风目标，在种类上有：分数目标、番种目标...
# 分数目标用一个整数表示，意思是下一次和牌后分数应该大于等于此目标
# 番种目标用一个包含若干番类的Array表示，表示下一次和牌应该达成此番种
# 对于场风目标，会在场风变化时结算。
static var prevalent_goal: int
static var seat_goal: Array
static var seat_goal_alternative = []
const MAX_FAN_POINT_CHOICE = [-1, 4, 16, 48, 88]

static func init():
	score = 0
	prevalent_wind = 1
	seat_wind = 1
	
	game_round = 1
	
	choose_seat_goal()
	choose_prevalent_goal()

static func next_wind():
	seat_wind += 1
	if seat_wind > 4:
		prevalent_wind += 1
		seat_wind = 1
		if prevalent_wind > 4:
			prevalent_wind = 1
		
		seat_goal.clear()
		seat_goal_alternative.clear()
		choose_prevalent_goal()
		
		TileManager.map_clear()
		
		EventBus.NextRound.emit()
	
	choose_seat_goal()
	game_round += 1

static func choose_prevalent_goal():
	@warning_ignore("integer_division")
	#prevalent_goal = ((game_round-1) / 4 + 1) * 64
	prevalent_goal = ((game_round-1) / 4 + 1) ** 2 * 32

static func choose_seat_goal():
	if seat_goal_alternative == []:
		for item in MahjongJudger.FAN_SPECIAL:
			if item.point <= MAX_FAN_POINT_CHOICE[prevalent_wind] and item.point > MAX_FAN_POINT_CHOICE[prevalent_wind-1]:
				seat_goal_alternative.append(item)
		for item in MahjongJudger.FAN_NORMAL:
			if item.point <= MAX_FAN_POINT_CHOICE[prevalent_wind] and item.point > MAX_FAN_POINT_CHOICE[prevalent_wind-1]:
				seat_goal_alternative.append(item)
		for item in MahjongJudger.FAN_RECALCULABLE:
			if item.point <= MAX_FAN_POINT_CHOICE[prevalent_wind] and item.point > MAX_FAN_POINT_CHOICE[prevalent_wind-1]:
				seat_goal_alternative.append(item)
	
	while len(seat_goal) < 3:
		seat_goal.append(seat_goal_alternative.pick_random())
		seat_goal_alternative.erase(seat_goal[-1])
	

static func game_check(fan_result: Array):
	if seat_wind == 4:
		if score < prevalent_goal:
			EventBus.GameEnd.emit()
			return
	var is_fan_made = false
	for item in fan_result:
		var i = seat_goal.size() - 1
		while i > -1:
			if item == seat_goal[i].name:
				is_fan_made = true
				seat_goal.pop_at(i)
			i -= 1
	if not is_fan_made:
		#EventBus.GameEnd.emit()
		pass
	next_wind()
