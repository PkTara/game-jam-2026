
extends CanvasModulate

@export var gradient:GradientTexture1D

func _ready():
	GameState.day_tracker.set_canvas_modulate(self)
