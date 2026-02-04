extends CharacterBody2D

@export var movement_speed: float = 40.0
@onready var _animated_sprite: AnimatedSprite2D = get_node("AnimatedSprite2D")

@export var dialogue_resource : Resource = load("res://dialogue_baloon/dialogues/default.dialogue")
@onready var ghost_name : String = "Ghost"
@onready var name_label : Label = $Name

@export var follow_node : Node



func _ready() -> void:
	if dialogue_resource: $Interact.dialogue_resource = dialogue_resource
	
	if name:
		ghost_name = name
	name_label.text = ghost_name
	#set_movement_target(Vector2(1000,0))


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
		
	if velocity == Vector2(0,0):
		_animated_sprite.play("idle")

		

func _on_velocity_computed(safe_velocity: Vector2):
	velocity = safe_velocity
	
	animation_tilt(velocity)
		
	
	move_and_slide()
