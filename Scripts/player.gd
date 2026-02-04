extends CharacterBody2D

var speed = 400  # speed in pixels/sec


@onready var _animated_sprite = $AnimatedSprite2D
@onready var _interact_ray = $InteractRay

func _physics_process(delta):
	var direction = Input.get_vector("left", "right", "up", "down")
	velocity = direction * speed
	
 
	
	move_and_slide()
	
		
	
func set_animation(animation_name : String):
	_animated_sprite.play(animation_name)
	
func equipt_item(item_texture : Texture2D):
	$Item_Equip.texture = item_texture
		
	

func _input(event: InputEvent) -> void:
	
	if event.is_action_pressed("up"):
		_animated_sprite.play("idle_backward")
		_interact_ray.set_ray_rotation( PI)
		
	if event.is_action_pressed("down"):
		_animated_sprite.play("idle_forward")
		_interact_ray.set_ray_rotation( 0)
		
	if event.is_action_pressed("left"):
		_animated_sprite.play("idle_tilt")
		_animated_sprite.flip_h = true
		_interact_ray.set_ray_rotation( PI/2)
		
		
	if event.is_action_pressed("right"):
		_animated_sprite.play("idle_tilt")
		_animated_sprite.flip_h = false
		_interact_ray.set_ray_rotation( 3 * PI/2)
	
