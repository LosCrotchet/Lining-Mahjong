extends Node2D

@onready var label: Label = $GameInfoPanel/Label

@onready var hand_base: TileMapLayer = $HandGrid/Base
@onready var hand_content: TileMapLayer = $HandGrid/Content
@onready var hand_grid: TileMapLayer = $HandGrid/Grid


@onready var tile_base: TileMapLayer = $TileGrid/Base
@onready var tile_content: TileMapLayer = $TileGrid/Content
@onready var tile_grid: TileMapLayer = $TileGrid/Grid
@onready var info_label: Label = $GameInfoPanel/Label

const SUITS = ["m", "s", "p", "z"]

var hand = []
var last_hand_coord = Vector2i(-1, -1)
var last_tile_coord = Vector2i(-1, -1)
var hand_coord = Vector2i(-1, -1)
var tile_coord = Vector2i(-1, -1)

var is_able_to_tile = true
var last_set_tile = ""

func hand_check():
	var cnt = 0
	for i in range(14):
		if hand[i] == "":
			cnt += 1
			if cnt > 1:
				info_label.text = ""
				return
	# 直接传入hand会导致手牌顺序变化，实际情况中传入hand.duplicate()
	var tmp_hand = hand.duplicate()
	for i in range(13, -1, -1):
		if tmp_hand[i] == "":
			tmp_hand.pop_at(i)
	var res
	if cnt == 0:
		res = MahjongJudger.judge(tmp_hand)
	else:
		res = MahjongJudger.wait_for(tmp_hand)
	info_label.text = ""
	if res == []:
		info_label.text = "未和牌" if cnt == 0 else "未听牌"
		return
	if cnt == 1:
		# 听牌
		for item in res:
			var s = 0
			for k in item[1]:
				s += k[1] * k[2]
			info_label.text += "听 %s  %3d 番" % [item[0], s]
			info_label.text += "\n"
	if cnt == 0:
		# 和牌
		var s = 0
		for item in res:
			info_label.text += "%6d 番  %s" % [item[1]*item[2], item[0] + ((" × %d"%item[2]) if item[2] > 1 else "")]
			info_label.text += "\n"
			s += item[1]*item[2]
		info_label.text += "共%4d 番\n" % s

func _ready() -> void:
	hand_content.clear()
	hand_grid.clear()
	
	tile_grid.clear()
	hand.clear()
	
	for i in range(14):
		hand.append("")

func _physics_process(delta: float) -> void:
	hand_grid_update()
	tile_grid_update()
	
	for i in range(14):
		if hand[i] != "":
			hand_base.set_cell(Vector2i(i, 0), 2, Vector2i(0, 1))
			var c = get_tile_coord(hand[i])
			hand_content.set_cell(Vector2i(i, 0), 1, c)
		else:
			hand_base.set_cell(Vector2i(i, 0), 2, Vector2i(1, 1))
			hand_content.erase_cell(Vector2i(i, 0))
	
	if Input.is_action_pressed("confirm"):
		if tile_coord not in [Vector2i(-1, -1), Vector2i(8, 3), Vector2i(7, 3)]:
			var the_tile = str(tile_coord.x+1) + SUITS[tile_coord.y]
			if is_able_to_tile or the_tile != last_set_tile:
				for i in range(14):
					if hand[i] == "":
						hand[i] = the_tile
						last_set_tile = the_tile
						$Timer.start()
						is_able_to_tile = false
						hand_check()
						break
			
	if Input.is_action_pressed("cancel"):
		if hand_coord != Vector2i(-1, -1):
			if hand[hand_coord.x] != "":
				hand[hand_coord.x] = ""
				hand_check()
	

func get_tile_coord(tile_name):
	var x = (int(tile_name[0])-1)
	var y = SUITS.find(tile_name[1])
	return Vector2i(x, y)

func hand_grid_update():
	var mouse = get_global_mouse_position()
	var hand_mouse_position = mouse - $HandGrid.position - hand_base.position

	if hand_mouse_position.x < 0 or hand_mouse_position.x >= 14*52 or\
	hand_mouse_position.y < 0 or hand_mouse_position.y >= 52:
		if last_hand_coord == Vector2i(-1, -1):
			return
		hand_grid.erase_cell(last_hand_coord)
		hand_coord = Vector2i(-1, -1)
		last_hand_coord = Vector2i(-1, -1)
		return
	
	@warning_ignore("integer_division")
	var grid_x = int(hand_mouse_position.x) / 52
	@warning_ignore("integer_division")
	var grid_y = int(hand_mouse_position.y) / 52
	hand_coord = Vector2i(grid_x, grid_y)
	
	hand_grid.erase_cell(last_hand_coord)
	hand_grid.set_cell(hand_coord, 2, Vector2i(1, 0))
	last_hand_coord = hand_coord

func tile_grid_update():
	var mouse = get_global_mouse_position()
	var tile_mouse_position = mouse - $TileGrid.position - tile_base.position

	if tile_mouse_position.x < 0 or tile_mouse_position.x >= 9*52 or\
	tile_mouse_position.y < 0 or tile_mouse_position.y >= 4*52:
		if last_tile_coord == Vector2i(-1, -1):
			return
		tile_grid.erase_cell(last_tile_coord)
		tile_coord = Vector2i(-1, -1)
		last_tile_coord = Vector2i(-1, -1)
		return
	
	@warning_ignore("integer_division")
	var grid_x = int(tile_mouse_position.x) / 52
	@warning_ignore("integer_division")
	var grid_y = int(tile_mouse_position.y) / 52
	tile_coord = Vector2i(grid_x, grid_y)
	
	tile_grid.erase_cell(last_tile_coord)
	tile_grid.set_cell(tile_coord, 2, Vector2i(1, 0))
	last_tile_coord = tile_coord


func _on_timer_timeout() -> void:
	is_able_to_tile = true
