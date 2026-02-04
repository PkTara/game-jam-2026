extends PanelContainer
@export var item : Item


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func set_item(item : Item):
	
	$Sprite2D.texture = item.sprite

func set_sprite(sprite : Texture2D):
	$Sprite2D.texture = sprite

func set_active(state : bool):
	if state:
		modulate =Color(0.812, 0.141, 0.124, 1.0)
	else:
		modulate = Color(1.0, 1.0, 1.0, 1.0)
	
	
	
func toggle_active(state: bool):
	state = !state
	if state:
		modulate =Color(0.812, 0.141, 0.124, 1.0)
	else:
		modulate = Color(1.0, 1.0, 1.0, 1.0)
		
