extends Node2D

@export var tile_set : TileMapLayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	tile_set = get_tree().get_nodes_in_group("player_place_tiles")[0]
	
func use():
	print("I'm being used! SHOVELLLL!")

	var world_mouse = tile_set.get_global_mouse_position()
	var coords = tile_set.local_to_map(world_mouse)


	#tile_set.set_cell(coords, 2, Vector2i(0,0))
	tile_set.set_cells_terrain_connect([coords], 0, 3 )

	

func _input(event):
	pass
		

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
