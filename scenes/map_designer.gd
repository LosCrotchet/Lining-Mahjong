extends Node2D

@onready var base: TileMapLayer = $MapGrid/Base
@onready var cursor: TileMapLayer = $MapGrid/Cursor

var map = []

var last_tile_coord = Vector2i(-1, -1)
var tile_coord = Vector2i(-1, -1)

var is_able_to_tile = true
var last_set_tile = ""

func _ready() -> void:
	cursor.clear()
	for i in range(14):
		map.append([])
		for j in range(14):
			base.set_cell(Vector2i(i, j), 2, Vector2i(0, 0))
			map[i].append(0)
		base.set_cell(Vector2i(-1, i), 2, Vector2i(i, 1))
		base.set_cell(Vector2i(i, -1), 2, Vector2i(i, 2))

func tile_grid_update():
	
	for i in range(14):
		map.append([])
		for j in range(14):
			base.set_cell(Vector2i(i, j), 2, Vector2i(map[j][i], 0))
	
	var mouse = get_global_mouse_position()
	var tile_mouse_position = mouse - $MapGrid.position - base.position

	if tile_mouse_position.x < 0 or tile_mouse_position.x >= 14*52 or\
	tile_mouse_position.y < 0 or tile_mouse_position.y >= 14*52:
		if last_tile_coord == Vector2i(-1, -1):
			return
		cursor.erase_cell(last_tile_coord)
		tile_coord = Vector2i(-1, -1)
		last_tile_coord = Vector2i(-1, -1)
		return
	
	@warning_ignore("integer_division")
	var grid_x = int(tile_mouse_position.x) / 52
	@warning_ignore("integer_division")
	var grid_y = int(tile_mouse_position.y) / 52
	tile_coord = Vector2i(grid_x, grid_y)
	
	cursor.erase_cell(last_tile_coord)
	cursor.set_cell(tile_coord, 2, Vector2i(0, 3))
	last_tile_coord = tile_coord

func _physics_process(delta: float) -> void:
	tile_grid_update()

	if Input.is_action_pressed("confirm"):
		if tile_coord != Vector2i(-1, -1):
			map[tile_coord.y][tile_coord.x] = 1
			
	if Input.is_action_pressed("cancel"):
		if tile_coord != Vector2i(-1, -1):
			map[tile_coord.y][tile_coord.x] = 0


func _on_reset_pressed() -> void:
	for i in range(14):
		for j in range(14):
			map[i][j] = 0


func _on_save_map_pressed() -> void:
	var s = ""
	var cnt = 0
	var now = map[0][0]
	for i in range(14):
		for j in range(14):
			if map[i][j] != now:
				s += (str(cnt) + ('T' if now == 1 else 'F'))
				cnt = 0
				now = map[i][j]
			cnt += 1
	s += (str(cnt) + ('T' if now == 1 else 'F'))
	print(s)
	$ResultLabel.text = s
