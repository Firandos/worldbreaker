extends TileMapLayer

var timing = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if timing != 0:
		timing = timing + 1
		var a = len(get_used_cells())-(timing/100)
		var scoreboard = get_node("/root/Overarch/Label")
		scoreboard.text = "score: " + str(a)	
		if a >= 10:
			var window = get_node("/root/Overarch/PlayerCharacter/Popup")
			window.won()
		if a < -2:
			var window = get_node("/root/Overarch/PlayerCharacter/Popup")
			window.lost()
	pass

func add_bush(location: Vector2i) ->void:
	timing = timing + 1
	set_cell(location, 0, Vector2i(1,0))
	for cell in get_surrounding_cells(location):
		if get_cell_atlas_coords(cell) == Vector2i(1,0):
			set_cell(cell, 0, Vector2i(0,0))
		for next_cell in get_surrounding_cells(cell):
			if get_cell_atlas_coords(next_cell) == Vector2i(1,0):
				if next_cell != location:
					set_cell(next_cell, 0, Vector2i(0,0))
	pass
