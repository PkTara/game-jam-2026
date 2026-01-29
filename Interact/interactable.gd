extends CollisionObject2D
class_name Interactable

@export var prompt_message = "Interact"

@export var follow_node : Node2D 


@export var dialogue_resource : Resource = load("res://helloDialogue.dialogue")
func interact(body):
	print(body.name, " interacted with ", name)
	var named = "name"
	DialogueManager.show_dialogue_balloon(dialogue_resource, "start", [{"named" : named}])

func _physics_process(delta: float) -> void:
	if follow_node:
		global_position = follow_node.global_position
