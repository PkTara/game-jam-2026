extends Node


@export var slots : Array[Item]
var slot_container = preload("res://inventory/inventory_box.tscn")
var array_slots = []
var active_index := 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in range(len(slots)):
		var new_slot_container = slot_container.instantiate()
		if (slots[i]):
			new_slot_container.set_item(slots[i])
		$HBoxContainer.add_child(new_slot_container)
		array_slots.append(new_slot_container)
		
	print(len(slots))
	if slots != []:
		$Item_Function.add_child(slots[active_index].node_functionality.instantiate())
		
	array_slots[active_index].set_active()
		
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("use_item"):
		$Item_Function.get_children()[0].use()
		pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#print(slots)
	pass
