class_name Item
extends Resource

@export var name: String
@export var sprite : Texture2D
@export var source : int = -1
@export var tile_coords : Array[Vector2i] = [Vector2i(-1, -1)]


@export var node_functionality : PackedScene

func use_item():
	if node_functionality:
		node_functionality.use()
	pass
	
	
