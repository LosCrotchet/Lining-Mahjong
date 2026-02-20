extends Panel

const SUITS = ["m", "s", "p", "z"]
var now_cursor_coord: Vector2i = Vector2i(-1, -1)
var now_tiles: Array = [-1, []]
@export var enable: bool = true

func _ready() -> void:
	$Base.clear()
	$Content.clear()
	EventBus.GameEnd.connect(_on_game_end)

func _physics_process(delta: float) -> void:
	update_base()

func cursor_clear():
	$Cursor.clear()
	$CursorBase.clear()
	$CursorContent.clear()

func update_base():
	for i in range(GameManager.MAP_SIZE):
		for j in range(GameManager.MAP_SIZE):
			if TileManager.map[j][i] == "":
				$Base.set_cell(Vector2i(i, j), 2, Vector2i(1, 0))
				$Content.erase_cell(Vector2i(i, j))
			else:
				$Base.set_cell(Vector2i(i, j), 2, Vector2i(0, 0))
				$Content.set_cell(Vector2i(i, j), 1, get_tile_coord(TileManager.map[j][i]))

func update_cursor(coord: Vector2i, tiles: Array) -> bool:
	if not enable:
		cursor_clear()
		return false
	
	if coord != now_cursor_coord or tiles != now_tiles:
		cursor_clear()
	
	match len(tiles[1]):
		1:
			$CursorBase.set_cell(coord, 2, Vector2i(0, 0))
			$CursorContent.set_cell(coord, 1, get_tile_coord(tiles[1][0]))
			if TileManager.map[coord.y][coord.x] == "":	
				$Cursor.set_cell(coord, 2, Vector2i(0, 5))
				return true
			else:
				if TileManager.left_replace_time > 0:
					$Cursor.set_cell(coord, 2, Vector2i(0, 3))
				else:
					$Cursor.set_cell(coord, 2, Vector2i(0, 4))
				return false
		2:
			match tiles[0]:
				0:
					$CursorBase.set_cell(coord, 2, Vector2i(0, 0))
					$CursorContent.set_cell(coord, 1, get_tile_coord(tiles[1][0]))
					$CursorBase.set_cell(coord+Vector2i(0, 1), 2, Vector2i(0, 0))
					$CursorContent.set_cell(coord+Vector2i(0, 1), 1, get_tile_coord(tiles[1][1]))
					if coord.y < GameManager.MAP_SIZE-1 and TileManager.map[coord.y][coord.x] == "" and TileManager.map[coord.y+1][coord.x] == "":
						$Cursor.set_cell(coord, 2, Vector2i(3, 5))
						$Cursor.set_cell(coord+Vector2i(0, 1), 2, Vector2i(1, 5))
						return true
					else:
						$Cursor.set_cell(coord, 2, Vector2i(3, 4))
						$Cursor.set_cell(coord+Vector2i(0, 1), 2, Vector2i(1, 4))
						return false
				1:
					$CursorBase.set_cell(coord, 2, Vector2i(0, 0))
					$CursorContent.set_cell(coord, 1, get_tile_coord(tiles[1][0]))
					$CursorBase.set_cell(coord+Vector2i(1, 0), 2, Vector2i(0, 0))
					$CursorContent.set_cell(coord+Vector2i(1, 0), 1, get_tile_coord(tiles[1][1]))
					if coord.x < GameManager.MAP_SIZE-1 and TileManager.map[coord.y][coord.x] == "" and TileManager.map[coord.y][coord.x+1] == "":
						$Cursor.set_cell(coord, 2, Vector2i(2, 5))
						$Cursor.set_cell(coord+Vector2i(1, 0), 2, Vector2i(4, 5))
						return true
					else:
						$Cursor.set_cell(coord, 2, Vector2i(2, 4))
						$Cursor.set_cell(coord+Vector2i(1, 0), 2, Vector2i(4, 4))
						return false
		3:
			match tiles[0]:
				0:
					$CursorBase.set_cell(coord, 2, Vector2i(0, 0))
					$CursorContent.set_cell(coord, 1, get_tile_coord(tiles[1][1]))
					$CursorBase.set_cell(coord+Vector2i(0, 1), 2, Vector2i(0, 0))
					$CursorContent.set_cell(coord+Vector2i(0, 1), 1, get_tile_coord(tiles[1][2]))
					$CursorBase.set_cell(coord-Vector2i(0, 1), 2, Vector2i(0, 0))
					$CursorContent.set_cell(coord-Vector2i(0, 1), 1, get_tile_coord(tiles[1][0]))
					if 0 < coord.y and coord.y < GameManager.MAP_SIZE-1 and TileManager.map[coord.y][coord.x] == "" and TileManager.map[coord.y+1][coord.x] == "" and TileManager.map[coord.y-1][coord.x] == "":
						$Cursor.set_cell(coord, 2, Vector2i(5, 5))
						$Cursor.set_cell(coord+Vector2i(0, 1), 2, Vector2i(1, 5))
						$Cursor.set_cell(coord-Vector2i(0, 1), 2, Vector2i(3, 5))
						return true
					else:
						$Cursor.set_cell(coord, 2, Vector2i(5, 4))
						$Cursor.set_cell(coord+Vector2i(0, 1), 2, Vector2i(1, 4))
						$Cursor.set_cell(coord-Vector2i(0, 1), 2, Vector2i(3, 4))
						return false
				1:
					$CursorBase.set_cell(coord, 2, Vector2i(0, 0))
					$CursorContent.set_cell(coord, 1, get_tile_coord(tiles[1][1]))
					$CursorBase.set_cell(coord+Vector2i(1, 0), 2, Vector2i(0, 0))
					$CursorContent.set_cell(coord+Vector2i(1, 0), 1, get_tile_coord(tiles[1][2]))
					$CursorBase.set_cell(coord-Vector2i(1, 0), 2, Vector2i(0, 0))
					$CursorContent.set_cell(coord-Vector2i(1, 0), 1, get_tile_coord(tiles[1][0]))
					if 0 < coord.x and coord.x < GameManager.MAP_SIZE-1 and TileManager.map[coord.y][coord.x] == "" and TileManager.map[coord.y][coord.x+1] == "" and TileManager.map[coord.y][coord.x-1] == "":
						$Cursor.set_cell(coord, 2, Vector2i(6, 5))
						$Cursor.set_cell(coord+Vector2i(1, 0), 2, Vector2i(4, 5))
						$Cursor.set_cell(coord-Vector2i(1, 0), 2, Vector2i(2, 5))
						return true
					else:
						$Cursor.set_cell(coord, 2, Vector2i(6, 4))
						$Cursor.set_cell(coord+Vector2i(1, 0), 2, Vector2i(4, 4))
						$Cursor.set_cell(coord-Vector2i(1, 0), 2, Vector2i(2, 4))
						return false
	return false


func get_tile_coord(tile_name):
	var x = (int(tile_name[0])-1)
	var y = SUITS.find(tile_name[1])
	return Vector2i(x, y)


func _on_game_end() -> void:
	cursor_clear()
	enable = false
