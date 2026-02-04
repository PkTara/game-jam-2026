extends Node

@export var has_met_keeper = false
@export var doggie_love : int = 0

@onready var DoggieScript = $DoggieLove

@onready var day_tracker = $DayTracker





# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$MorgueShop.visible = false
	pass # Replace with function body.


func set_morgue_active():
	$MorgueShop.visible = true
	get_tree().pause = true
	




# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func test_func(word : String):
	print_debug(word)
	$MorgueShop.visible = true
