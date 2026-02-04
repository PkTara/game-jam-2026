extends Button

@export var dead_person : Dead_Person

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if dead_person:
		$skull_sprite.visible = true
		if dead_person.skull_person:
			$skull_sprite.texture = dead_person.skull_person



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
