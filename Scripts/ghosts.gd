@tool
extends CharacterBody2D

@export var movement_speed: float = 40.0
@onready var _animated_sprite: AnimatedSprite2D = $All_Sprites/Skin

@export var dialogue_resource : Resource = load("res://dialogue_baloon/dialogues/default.dialogue")
@onready var ghost_name : String = "Ghost"
@onready var name_label : Label = $Name

@export var sprite_frames : SpriteFrames = preload("res://resources/ghosts.tres")

## ========= Change Sprite Appearance ===========================


@export var hair_resource : Sprite_Hair : set = set_hair
@export var top_resource : Sprite_Top : set = set_top
@export var bottom_resource : Sprite_Bottom : set = set_bottom

@export_category("Sprite Customisability")
@onready var hair_sprite := $All_Sprites/Hair as AnimatedSprite2D
@onready var top_sprite := $All_Sprites/Top as AnimatedSprite2D
@onready var bottom_sprite := $All_Sprites/Bottom as AnimatedSprite2D



func apply_all():
	set_hair(hair_resource)
	set_top(top_resource)
	set_bottom(bottom_resource)

func set_hair(value: Sprite_Hair) -> void:
	hair_resource = value
	if hair_sprite and value:
		hair_sprite.sprite_frames = value
	
		#hair_sprite.play()

func set_top(value: Sprite_Top) -> void:
	top_resource = value
	if top_sprite and value:
		top_sprite.sprite_frames = value.frames
		#top_sprite.play()

func set_bottom(value: Sprite_Bottom) -> void:
	bottom_resource = value
	if bottom_sprite and value:
		bottom_sprite.sprite_frames = value.frames
		#bottom_sprite.play()
		

## Rest of the bloody script ==============================


func _ready() -> void:
	apply_all()
	
	
	if dialogue_resource: $Interact.dialogue_resource = dialogue_resource
	
	if sprite_frames:
		_animated_sprite.sprite_frames = sprite_frames
	
	if name:
		ghost_name = name
	name_label.text = ghost_name

	

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("interact"):
		#DialogueManager.show_dialogue_balloon(dialogue_resource, "start")
		pass
		
	
func set_sprites_playing(animation : String):
	for child in $All_Sprites.get_children():
		child.play(animation)
		
func set_sprites_flip_h(state):
	for child in $All_Sprites.get_children():
		child.flip_h = state
	
func animation_tilt(velocity):

	if velocity.y > 0:
		set_sprites_playing("idle_forward")
		
	if velocity.y < 0:
		set_sprites_playing("idle_backward")
		
	if velocity.x < 0:
		set_sprites_playing("idle_tilt")
		set_sprites_flip_h(true)
		
	if velocity.x > 0:
		set_sprites_playing("idle_tilt")
		set_sprites_flip_h(false)	
		

	
