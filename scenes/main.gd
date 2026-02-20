extends Node2D

@onready var content: TileMapLayer = $GameGrid/Content
@onready var base: TileMapLayer = $GameGrid/Base

@onready var prevalent_wind_content: Sprite2D = $PrevalentWindPanel/Content
@onready var seat_wind_content: Sprite2D = $SeatWindPanel/Content
@onready var remain_label: Label = $RemainPanel/RemainLabel

@onready var score_label: Label = $ScorePanel/ScoreLabel
@onready var score_detail_label: Label = $ScoreDetailPanel/ScoreDetailLabel

const SUITS = ["m", "s", "p", "z"]
var GAME_SEED = "los"

const BUBBLE_SEP = 0.5

var is_started = false
var sure_to_exit: bool = false
var last_grid_coord: Vector2i
var now_coord: Vector2i
var is_able_to_set: bool = false

var tile_result = []

## 游戏配置相关

func exit():
	if not sure_to_exit:
		$Exit.text = "确定？"
		sure_to_exit = true
		$Exit/ExitTimer.start()
	else:
		get_tree().quit()

func _on_exit_timer_timeout() -> void:
	$Exit.text = "退出\n游戏"
	sure_to_exit = false

func random_seed():
	var s = ""
	for i in range(8):
		s += char(randi_range(65, 90))
	return s

func restart():
	GAME_SEED = random_seed()
	seed(GAME_SEED.hash())
	
	content.clear()
	base.clear()
	
	TileManager.init()
	GameManager.init()
	
	seat_wind_content.region_rect = Rect2(432, 144, 48, 48)
	prevalent_wind_content.region_rect = Rect2(432, 144, 48, 48)
	remain_label.text = ""
	
	score_label.text = str(GameManager.score)
	
	score_detail_label.text = ""
	
	$GameEndPanel.visible = false
	$GameGrid.enable = true
	
	is_able_to_set = true
	
	for i in range(GameManager.MAP_SIZE):
		for j in range(GameManager.MAP_SIZE):
			base.set_cell(Vector2i(i, j), 2, Vector2i(1, 0))
		base.set_cell(Vector2i(-1, i), 2, Vector2i(i, 1))
		base.set_cell(Vector2i(i, -1), 2, Vector2i(i, 2))
	
	is_started = true

func _ready() -> void:
	EventBus.GameEnd.connect(_on_game_end)
	EventBus.GameEnd.connect(_end_clear_map)
	EventBus.HuPlaying.connect(play_hu_animation)
	EventBus.HuPlayedOver.connect(hu_played_over)
	EventBus.NextRound.connect(_on_next_round)
	
	restart()
	
	is_started = true
	
	$GameVersionLabel.text = "游戏版本：0.0.1\n游戏种子：" + GAME_SEED

## 游戏更新相关

func grid_display():
	
	var mouse_position = get_global_mouse_position()
	var grid_mouse_position = mouse_position - $GameGrid.position - $GameGrid/Cursor.position

	if grid_mouse_position.x < 0 or grid_mouse_position.x >= GameManager.MAP_SIZE*52 or\
	grid_mouse_position.y < 0 or grid_mouse_position.y >= GameManager.MAP_SIZE*52:
		if last_grid_coord == Vector2i(-1, -1):
			return
		$GameGrid.cursor_clear()
		now_coord = Vector2i(-1, -1)
		last_grid_coord = Vector2i(-1, -1)
		return

	@warning_ignore("integer_division")
	var grid_x = int(grid_mouse_position.x) / 52
	@warning_ignore("integer_division")
	var grid_y = int(grid_mouse_position.y) / 52
	now_coord = Vector2i(grid_x, grid_y)
	
	if now_coord == last_grid_coord and now_coord != Vector2i(-1, -1):
		return

	$GameGrid.update_cursor(now_coord, TileManager.tile_now_choice)
	
	last_grid_coord = now_coord
	
func _input(event):
	if event.is_action_pressed("confirm"):
		if now_coord != Vector2i(-1, -1):
			if is_able_to_set:
				if $GameGrid.update_cursor(now_coord, TileManager.tile_now_choice):
					$AudioBus/MahjongSound.play()
					TileManager.set_tile_choice(now_coord)	
					play_grid_border_animation()	
					TileManager.map_check()
					$GameGrid.update_cursor(now_coord, TileManager.tile_now_choice)
				elif TileManager.map[now_coord.y][now_coord.x] != "" and\
				 len(TileManager.tile_now_choice[1]) == 1 and TileManager.left_replace_time > 0:
					$AudioBus/Metal.play()
					TileManager.left_replace_time -= 1
					var t = TileManager.map[now_coord.y][now_coord.x]
					TileManager.map[now_coord.y][now_coord.x] = TileManager.tile_now_choice[1][0]
					TileManager.tile_now_choice[1][0] = t
					$GameGrid.update_cursor(now_coord, TileManager.tile_now_choice)


func play_grid_border_animation():
	$GameGrid/Cursor.visible = false
	$GameGrid/CursorBase.visible = false
	$GameGrid/CursorContent.visible = false
	await get_tree().create_timer(0.15).timeout
	$GameGrid/Cursor.visible = true
	$GameGrid/CursorBase.visible = true
	$GameGrid/CursorContent.visible = true

# 更新游戏显示信息
func game_info_update():
	remain_label.text = str(len(TileManager.wall)+len(TileManager.tile_next_choice[1]))
	
	$NextPanel.update(TileManager.tile_next_choice)
	
	#$ScoreDetailPanel.update()
	
	prevalent_wind_content.region_rect = Rect2((GameManager.prevalent_wind-1)*48, 3*48, 48, 48)
	seat_wind_content.region_rect = Rect2((GameManager.seat_wind-1)*48, 3*48, 48, 48)
	
	var score_s = str(GameManager.score)
	if len(str(GameManager.score)) > 12:
		score_s = "%d.%d%de%d" % [int(score_s[0]), int(score_s[1]), int(score_s[2]), len(score_s)-1]
	else:
		for i in range(len(str(GameManager.score))-4, 0, -4):
			score_s = score_s.insert(i, ",")
		
	score_label.text = score_s
	
	
	$PrevalentGoalPanel/PrevalentGoalLabel.text = "分数达到 %d" % GameManager.prevalent_goal
	$SeatGoalPanel/SeatGoalLabel.text = "达成番种 %s" % GameManager.seat_goal[0].name
	$SeatGoalPanel/SeatGoalLabel2.text = "达成番种 %s" % GameManager.seat_goal[1].name
	$SeatGoalPanel/SeatGoalLabel3.text = "达成番种 %s" % GameManager.seat_goal[2].name
	
	$GameRoundLabel.text = "第 %d 盘" % GameManager.game_round
	

func get_tile_coord(tile_name):
	var x = (int(tile_name[0])-1)
	var y = SUITS.find(tile_name[1])
	return Vector2i(x, y)

		
func _physics_process(_delta: float) -> void:
	if is_started:
		game_info_update()
		
		grid_display()

func _on_game_end():
	#TileManager.map_clear()
	is_able_to_set = false
	$GameGrid.cursor_clear()
	$GameGrid.enable = false
	$GameEndPanel.visible = true
	
	$AudioBus/Bell.play()
	
	var winds = [-1, "东", "南", "西", "北"]
	$GameEndPanel/Description.text = "最远到达：%s风%s | 第%d盘" % [winds[GameManager.prevalent_wind], winds[GameManager.seat_wind], GameManager.game_round]
	$GameEndPanel/Description2.text = "得分：%d" % GameManager.score
	$GameEndPanel/Description3.text = "最高和牌：%d 番" % GameManager.max_win_fan

func _end_clear_map():
	await get_tree().create_timer(3).timeout
	
	is_started = false
	$ScoreDetailPanel/Bubble.pitch_scale = 1.0
	var all_left = []
	for i in range(GameManager.MAP_SIZE):
		for j in range(GameManager.MAP_SIZE):
			if TileManager.map[j][i] != "":
				all_left.append([j, i])
	
	var i = 1
	while len(all_left) > 0 and not is_started:
		var choice = all_left.pick_random()
		$ScoreDetailPanel/Bubble.play()
		TileManager.map[choice[0]][choice[1]] = ""
		all_left.erase(choice)
		await get_tree().create_timer(0.04 + 1 / (i*1.5)).timeout
		i += 1
	

func play_hu_animation(result: Array):
	$GameGrid.enable = false
	$ScoreDetailPanel/UpdateTimer.start(BUBBLE_SEP)

func shine_once():
	var tmp_map = []
	for i in range(GameManager.MAP_SIZE):
		tmp_map.append([])
		for j in range(GameManager.MAP_SIZE):
			tmp_map[i].append("")
	tmp_map = TileManager.map.duplicate_deep()
	for k in range(len(TileManager.map_result)):
		var res = TileManager.map_result[0][1]
		for i in range(GameManager.MAP_SIZE):
			if TileManager.map_result[k][0] > 0:
				TileManager.map[TileManager.map_result[k][0]-1][i] = ""
				TileManager.map[TileManager.map_result[k][0]][i] = ""
			else:
				TileManager.map[i][-TileManager.map_result[k][0]-1] = ""
				TileManager.map[i][-TileManager.map_result[k][0]] = ""
	await get_tree().create_timer(0.1).timeout
	for k in range(len(TileManager.map_result)):
		var res = TileManager.map_result[0][1]
		for i in range(GameManager.MAP_SIZE):
			if TileManager.map_result[k][0] > 0:
				TileManager.map[TileManager.map_result[k][0]-1][i] = tmp_map[TileManager.map_result[k][0]-1][i]
				TileManager.map[TileManager.map_result[k][0]][i] = tmp_map[TileManager.map_result[k][0]][i]
			else:
				TileManager.map[i][-TileManager.map_result[k][0]-1] = tmp_map[i][-TileManager.map_result[k][0]-1]
				TileManager.map[i][-TileManager.map_result[k][0]] = tmp_map[i][-TileManager.map_result[k][0]]

func hu_played_over():
	await get_tree().create_timer(BUBBLE_SEP * 2).timeout
	
	$AudioBus/MahjongShuffle.play()
	var all_fan_you_get = []
	
	for k in range(len(TileManager.map_result)):
		var res = TileManager.map_result[0][1]
		for delta in range(2):
			for i in range(GameManager.MAP_SIZE):
				if TileManager.map_result[k][0] > 0:
					if TileManager.map[TileManager.map_result[k][0]-delta][i] != "":
						TileManager.wall.append(TileManager.map[TileManager.map_result[k][0]-delta][i])
					TileManager.map[TileManager.map_result[k][0]-delta][i] = ""
				else:
					if TileManager.map[i][-TileManager.map_result[k][0]-delta] != "":
						TileManager.wall.append(TileManager.map[i][-TileManager.map_result[k][0]-delta])
					TileManager.map[i][-TileManager.map_result[k][0]-delta] = ""
				await get_tree().create_timer(0.05).timeout
		var s = 0
		for item in res:
			s += item[1] * item[2]
			all_fan_you_get.append(item[0])
		GameManager.score += s
		if s > GameManager.max_win_fan:
			GameManager.max_win_fan = s

	$GameGrid.enable = true
	
	if TileManager.tile_now_choice[1] == []:
		TileManager.tile_now_choice = [randi_range(0, 1), TileManager.choose_one()]
		TileManager.tile_next_choice = [randi_range(0, 1), TileManager.choose_one()]

	if len(TileManager.map_result) > 0:
		GameManager.game_check(all_fan_you_get)
	
	if len(TileManager.wall) == 0:
		EventBus.GameEnd.emit()
	
func _on_next_round():
	$AudioBus/Bell2.play()
