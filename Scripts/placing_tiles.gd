extends Node2D

@onready var tile_map = $player_placed
@onready var grid_lines = $grid

@export var object : Sprite2D

var is_active = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	toggle_active(false)
	pass # Replace with function body.

func toggle_active(state: bool):
	is_active = state
	grid_lines.visible = state


func _input(event : InputEvent):
	if event.is_action_pressed("place_block") and is_active:
		var coord = tile_map.local_to_map(get_global_mouse_position())
		
		tile_map.set_cell(coord, 2, Vector2i(0,0))
		tile_map.set_cell(Vector2(0,0), 2, Vector2i(0,0))
		print("placing block!")
		print(tile_map.get_cell_tile_data(coord))
		
	
	if event.is_action_pressed("build"):
		toggle_active(!is_active)
		
		

			
		

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if is_active:
		if object:
			object.global_position = get_global_mouse_position()
			
		
	pass
