extends Node2D

@onready var graves_node = $Graves
var grave = preload("res://inventory/Items/grave.tscn")
var graves = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
 
func create_grave(name : String, position: Vector2):
	print("New Grave Created. Name: " + name + " Position: " + str(position))
	var new_grave = grave.instantiate()
	new_grave.global_position = position
	$Graves.add_child(new_grave)
	
