@tool
extends Node2D

@export var hair_resource : Sprite_Hair : set = set_hair
@export var top_resource : Sprite_Top : set = set_top
@export var bottom_resource : Sprite_Bottom : set = set_bottom

@onready var hair_sprite := $Hair as AnimatedSprite2D
@onready var top_sprite := $Top as AnimatedSprite2D
@onready var bottom_sprite := $Bottom as AnimatedSprite2D

func _ready() -> void:
	apply_all()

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
		
