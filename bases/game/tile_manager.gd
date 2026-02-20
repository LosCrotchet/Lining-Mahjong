class_name TileManager extends Node

static var SUITS = ['m', 's', 'p', 'z']

# 牌堆相关
static var wall = []
static var map = []
static var map_result = []

# 内部变量
# tile_now_choice是当前放置的牌组合
# 第一个元素表示朝向，1是横向，0是纵向；后面的列表里是牌组合
static var tile_now_choice = [1, []]
static var tile_next_choice = [1, []]
# 牌组合有这样4种：
# 顺子（3）、刻子（3）、对子（2）、单张（1）
# 0, 1, 2, 3
const SHUFFLE_BAG = [0, 1, 2]
static var shuffle_bag = []

const MAX_REPLACE_TIME: int = 1 
static var left_replace_time: int = 0

static func init() -> void:
	if map == []:
		map = []
		for i in range(GameManager.MAP_SIZE):
			map.append([])
			for j in range(GameManager.MAP_SIZE):
				map[i].append("")
	map_clear()
	shuffle_wall()
	
	tile_now_choice = [randi_range(0, 1), choose_one()]
	tile_next_choice = [randi_range(0, 1), choose_one()]
	
	left_replace_time = MAX_REPLACE_TIME
	
static func map_clear():
	for i in range(GameManager.MAP_SIZE):
		for j in range(GameManager.MAP_SIZE):
			if map[i][j] != "":
				wall.append(map[i][j])
				map[i][j] = ""

static func shuffle_wall():
	wall.clear()
	for i in range(1, 10):
		for s in SUITS:
			if s == "z" and i > 7:
				continue
			for cnt in range(4):
				wall.append(str(i)+s)
	
	wall.shuffle()

static func choose_one():
	# 防止牌山空了报错
	if wall.is_empty():
		return []
		
	# 如果袋子空了，重置（放在前面是为了防止递归时取不到）
	if shuffle_bag.is_empty():
		shuffle_bag = SHUFFLE_BAG.duplicate()

	var choice = shuffle_bag.pick_random()
	shuffle_bag.erase(choice)
	left_replace_time = MAX_REPLACE_TIME
	
	match choice:
		0: # 顺子 (Sequence) - 3张连续
			var valid_sequences = []
			var checked_tiles = []
			
			# 遍历查找所有可能的顺子起手牌
			for t in wall:
				if t in checked_tiles: continue
				checked_tiles.append(t)
				
				var suit = t[1] # 获取花色 m, p, s, z
				if suit == 'z': continue # 字牌没有顺子
				
				var val = int(t[0])
				if val > 7: continue # 8和9无法作为顺子开头
				
				# 构造需要的后两张牌
				var t2 = str(val + 1) + suit
				var t3 = str(val + 2) + suit
				
				# 检查牌山中是否存在这两张牌
				if wall.has(t2) and wall.has(t3):
					valid_sequences.append([t, t2, t3])
			
			# 如果无法组成顺子，递归重抽，直到抽到别的类型
			if valid_sequences.is_empty():
				return choose_one()
				
			# 随机选取一种顺子组合并移除
			var seq = valid_sequences.pick_random()
			for card in seq:
				wall.erase(card) # erase只移除第一个匹配项，符合需求
			return seq

		1: # 刻子 (Triplet) - 3张相同
			var valid_triplets = []
			var checked_tiles = []
			
			for t in wall:
				if t in checked_tiles: continue
				checked_tiles.append(t)
				
				if wall.count(t) >= 3:
					valid_triplets.append(t)
			
			if valid_triplets.is_empty():
				return choose_one()
			
			var t = valid_triplets.pick_random()
			for i in range(3):
				wall.erase(t)
			return [t, t, t]

		2: # 对子 (Pair) - 2张相同
			var valid_pairs = []
			var checked_tiles = []
			
			for t in wall:
				if t in checked_tiles: continue
				checked_tiles.append(t)
				
				if wall.count(t) >= 2:
					valid_pairs.append(t)
					
			if valid_pairs.is_empty():
				return choose_one()
				
			var t = valid_pairs.pick_random()
			for i in range(2):
				wall.erase(t)
			return [t, t]

		3: # 单张 (Single)
			var res = wall.pick_random()
			wall.erase(res)
			return [res]

static func set_tile_choice(coord: Vector2i):
	match len(tile_now_choice[1]):
		1:
			map[coord.y][coord.x] = tile_now_choice[1][0]
		2:
			if tile_now_choice[0] == 0:
				map[coord.y][coord.x] = tile_now_choice[1][0]
				map[coord.y+1][coord.x] = tile_now_choice[1][1]
			else:
				map[coord.y][coord.x] = tile_now_choice[1][0]
				map[coord.y][coord.x+1] = tile_now_choice[1][1]
		3:
			if tile_now_choice[0] == 0:
				map[coord.y][coord.x] = tile_now_choice[1][1]
				map[coord.y+1][coord.x] = tile_now_choice[1][2]
				map[coord.y-1][coord.x] = tile_now_choice[1][0]
			else:
				map[coord.y][coord.x] = tile_now_choice[1][1]
				map[coord.y][coord.x+1] = tile_now_choice[1][2]
				map[coord.y][coord.x-1] = tile_now_choice[1][0]
	
	tile_now_choice = tile_next_choice.duplicate(true)
	tile_next_choice = [randi_range(0, 1), choose_one()]

static func map_check():
	map_result.clear()
	#for i in range(GameManager.MAP_SIZE):
	print(map)
	for i in range(GameManager.MAP_SIZE):
		if "" not in map[i]:
			# i行
			var res = MahjongJudger.judge(map[i].duplicate(), GameManager.prevalent_wind, GameManager.seat_wind)
			#var res = MahjongJudger.judge((map[i]+map[i+1]).duplicate(), GameManager.prevalent_wind, GameManager.seat_wind)
			if res:
				map_result.append([i+1, res])
		var hand = []
		for j in range(GameManager.MAP_SIZE):
			hand.append(map[j][i])
			#hand.append(map[j][i+1])
		if "" not in hand:
			# i列
			var res = MahjongJudger.judge(hand.duplicate(), GameManager.prevalent_wind, GameManager.seat_wind)
			if res:
				map_result.append([-(i+1), res])
	print(map_result)
	
	if len(map_result) > 0:
		EventBus.HuPlaying.emit(map_result)
	elif len(wall) == 0 and tile_now_choice[1] == []:
		EventBus.GameEnd.emit()
