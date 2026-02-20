extends Panel

const SUITS = ["m", "s", "p", "z"]

func _ready() -> void:
	$Base.clear()
	$Content.clear()

func get_tile_coord(tile_name):
	var x = (int(tile_name[0])-1)
	var y = SUITS.find(tile_name[1])
	return Vector2i(x, y)

func update(choice: Array):
	$Base.clear()
	$Content.clear()
	match len(choice[1]):
		0:
			$Base.clear()
			$Content.clear()
			return
		1:
			$Base.position = Vector2(34, 40)
			$Content.position = Vector2(34, 40)
			$Base.set_cell(Vector2i(1, 1), 2, Vector2i(0, 0))
			$Content.set_cell(Vector2i(1, 1), 1, get_tile_coord(choice[1][0]))
		2:
			if choice[0] == 0:
				$Base.position = Vector2(34, 56)
				$Content.position = Vector2(34, 56)
				$Base.set_cell(Vector2i(1, 0), 2, Vector2i(0, 0))
				$Base.set_cell(Vector2i(1, 1), 2, Vector2i(0, 0))
				$Content.set_cell(Vector2i(1, 0), 1, get_tile_coord(choice[1][0]))
				$Content.set_cell(Vector2i(1, 1), 1, get_tile_coord(choice[1][1]))
			else:
				$Base.position = Vector2(50, 40)
				$Content.position = Vector2(50, 40)
				$Base.set_cell(Vector2i(0, 1), 2, Vector2i(0, 0))
				$Base.set_cell(Vector2i(1, 1), 2, Vector2i(0, 0))
				$Content.set_cell(Vector2i(0, 1), 1, get_tile_coord(choice[1][0]))
				$Content.set_cell(Vector2i(1, 1), 1, get_tile_coord(choice[1][1]))
		3:
			if choice[0] == 0:
				$Base.position = Vector2(34, 40)
				$Content.position = Vector2(34, 40)
				$Base.set_cell(Vector2i(1, 0), 2, Vector2i(0, 0))
				$Base.set_cell(Vector2i(1, 1), 2, Vector2i(0, 0))
				$Base.set_cell(Vector2i(1, 2), 2, Vector2i(0, 0))
				$Content.set_cell(Vector2i(1, 0), 1, get_tile_coord(choice[1][0]))
				$Content.set_cell(Vector2i(1, 1), 1, get_tile_coord(choice[1][1]))
				$Content.set_cell(Vector2i(1, 2), 1, get_tile_coord(choice[1][2]))
			else:
				$Base.position = Vector2(34, 40)
				$Content.position = Vector2(34, 40)
				$Base.set_cell(Vector2i(0, 1), 2, Vector2i(0, 0))
				$Base.set_cell(Vector2i(1, 1), 2, Vector2i(0, 0))
				$Base.set_cell(Vector2i(2, 1), 2, Vector2i(0, 0))
				$Content.set_cell(Vector2i(0, 1), 1, get_tile_coord(choice[1][0]))
				$Content.set_cell(Vector2i(1, 1), 1, get_tile_coord(choice[1][1]))
				$Content.set_cell(Vector2i(2, 1), 1, get_tile_coord(choice[1][2]))
