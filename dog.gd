extends CharacterBody2D

@export var movement_speed: float = 40.0
@onready var navigation_agent: NavigationAgent2D = get_node("NavigationAgent2D")
@onready var _animated_sprite: AnimatedSprite2D = get_node("AnimatedSprite2D")

@export var dialogue_resource : Resource = load("res://dialogue_baloon/dialogues/default.dialogue")
@onready var ghost_name : String = "Ghost"
@onready var name_label : Label = $Name
@export var target_space : int = 50

@onready var target_follow := get_tree().get_nodes_in_group("player")[0]


func _ready() -> void:
	navigation_agent.velocity_computed.connect(Callable(_on_velocity_computed))
	if dialogue_resource: $Interact.dialogue_resource = dialogue_resource
	
	if name:
		ghost_name = name
	name_label.text = ghost_name
	#set_movement_target(Vector2(1000,0))

func set_movement_target(movement_target: Vector2):
	navigation_agent.set_target_position(movement_target)

func navigate():
	var target_position = target_follow.global_position
	if (global_position - target_position).length() > target_space:
		navigation_agent.target_position = target_position
	else:
		pass
		# Gahhhhh, need to remove target. And I need to go to bed.
	
	# Do not query when the map has never synchronized and is empty.
	if NavigationServer2D.map_get_iteration_id(navigation_agent.get_navigation_map()) == 0:
		return
	if navigation_agent.is_navigation_finished():
		return

	var next_path_position: Vector2 = navigation_agent.get_next_path_position()
	var new_velocity: Vector2 = global_position.direction_to(next_path_position) * movement_speed
	if navigation_agent.avoidance_enabled:
		navigation_agent.set_velocity(new_velocity)
	else:
		_on_velocity_computed(new_velocity)

func _physics_process(_delta):
	
	navigate()
	

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("interact"):
		#DialogueManager.show_dialogue_balloon(dialogue_resource, "start")
		pass
		
	
	
func animation_tilt(velocity):
		
	if velocity.x < 0:
		_animated_sprite.play("run")
		_animated_sprite.flip_h = false
		
	if velocity.x > 0:
		_animated_sprite.play("run")
		_animated_sprite.flip_h = true	
		

		

func _on_velocity_computed(safe_velocity: Vector2):
	velocity = safe_velocity
	
	animation_tilt(velocity)
		
	
	move_and_slide()
