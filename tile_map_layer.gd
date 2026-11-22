extends TileMapLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	var player = get_node("/root/Overarch/PlayerCharacter")
	var loc = local_to_map(to_local(player.global_position))
	var type = get_cell_atlas_coords(loc)
	if type[0] <= 3 and type[1] <= 1:
		var bushes = get_node("Obstacles")
		bushes.add_bush(loc)
	
	
