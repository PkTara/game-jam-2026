extends Node2D

@onready var camera = get_parent()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	
	print(camera)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("camera_scroll_up"):
		camera.zoom = (camera.zoom + Vector2(0.25, 0.25)).min(Vector2(2,2))
		
	if event.is_action_pressed("camera_scroll_down"):
		camera.zoom = (camera.zoom - Vector2(0.25, 0.25)).max(Vector2(0.5, 0.5))
