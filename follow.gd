extends Node2D


@onready var entity = get_parent()
@onready var movement_speed = entity.movement_speed
@onready var navigation_agent: NavigationAgent2D = entity.get_node("NavigationAgent2D")


@export_category("Wander Attributes")
@export var follow_enabled : bool = false
@export var wander_range : int = 400
@export var wander_timer : int = 2
@export var wander_ratio : int = 3

@export var target_space : int = 100
@onready var target_follow := get_tree().get_nodes_in_group("player")[0]

var rng = RandomNumberGenerator.new()
func _ready() -> void:
	navigation_agent.velocity_computed.connect(Callable(_on_velocity_computed))



func set_movement_target(movement_target: Vector2):
	navigation_agent.set_target_position(movement_target)

var is_wander_timer_active = false
func navigate():
	var target_position = target_follow.global_position
	if (global_position - target_position).length() > target_space:
		navigation_agent.target_position = target_position
	else:
		navigation_agent.target_position = global_position
	
	
	# Do not query when the map has never synchronized and is empty.
	if NavigationServer2D.map_get_iteration_id(navigation_agent.get_navigation_map()) == 0:
		return
	if navigation_agent.is_navigation_finished():
		return

	var next_path_position: Vector2 = navigation_agent.get_next_path_position()
	var new_velocity: Vector2 = entity.global_position.direction_to(next_path_position) * movement_speed
	if navigation_agent.avoidance_enabled:
		navigation_agent.set_velocity(new_velocity)
	else:
		_on_velocity_computed(new_velocity)

func _physics_process(_delta):
	
	if follow_enabled: navigate()
	

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("interact"):
		#DialogueManager.show_dialogue_balloon(dialogue_resource, "start")
		pass
		
	

		

		

func _on_velocity_computed(safe_velocity: Vector2):
	entity.velocity = safe_velocity
	
	entity.animation_tilt(entity.velocity)
		
	
	entity.move_and_slide()
