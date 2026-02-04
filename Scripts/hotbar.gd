extends Node


@export var slots : Array[Item]
var slot_container = preload("res://inventory/inventory_box.tscn")
var array_slots = []
var active_index := 0
var SLOT_LENGTH : int
@export var player = get_parent()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SLOT_LENGTH = len(slots)
	for i in range(len(slots)):
		var new_slot_container = slot_container.instantiate()
		if (slots[i]):
			new_slot_container.set_item(slots[i])
		$HBoxContainer.add_child(new_slot_container)
		array_slots.append(new_slot_container)
		

	set_item(active_index)
		
func set_item(index : int) :
	array_slots[active_index].set_active(false) 
	if index >= SLOT_LENGTH or index < 0:
		print_debug("ERROR: set_item index out of bounds. Index: " + str(index) + ", SLOT_LENGTH = " + str(SLOT_LENGTH))
		return null
		
	active_index = index
	var item = slots[active_index]
	if item:
		$Item_Function.add_child(item.node_functionality.instantiate())
		player.equipt_item(item.sprite)
	else:
		player.equipt_item(null)
		for child in $Item_Function.get_children():
			$Item_Function.remove_child(child)
	
	array_slots[active_index].set_active(true)
	

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("use_item"):
		var item_array = $Item_Function.get_children()
		if item_array:
			item_array[0].use()

		
	if event.is_action_pressed("next_toolbar_item"):
		set_item((active_index + 1 + 8) % SLOT_LENGTH)
	
	if event.is_action_pressed("prev_toolbar_item"):
		set_item((active_index - 1 + 8) % SLOT_LENGTH)
		
		
	# Toolbar Inputs	
	if event.is_action_pressed("toolbar_select_1"):
		set_item(0)
	if event.is_action_pressed("toolbar_select_2"):
		set_item(1)
	if event.is_action_pressed("toolbar_select_3"):
		set_item(2)
	if event.is_action_pressed("toolbar_select_4"):
		set_item(3)
	if event.is_action_pressed("toolbar_select_5"):
		set_item(4)
	if event.is_action_pressed("toolbar_select_6"):
		set_item(5)
	if event.is_action_pressed("toolbar_select_7"):
		set_item(6)
	if event.is_action_pressed("toolbar_select_8"):
		set_item(7)
		
		
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#print(slots)
	pass
	

	
