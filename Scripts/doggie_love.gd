extends Node2D


var love_counter : int = 0

func give_dog_follow():
	var dog_list = get_tree().get_nodes_in_group("dog")
	if dog_list: 
		var dog = dog_list[0]
		dog.follow_node.follow_enabled = true
