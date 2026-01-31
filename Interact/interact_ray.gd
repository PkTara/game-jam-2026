extends RayCast2D

@onready var prompt = $Prompt
@onready var ray = $RayCast2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _physics_process(delta: float) -> void:
	prompt.text = ""
	if ray.is_colliding():
		var collider = ray.get_collider()
		if collider is Interactable:
			prompt.text = collider.prompt_message
			
			if Input.is_action_just_pressed("interact"):
				collider.interact(self)
			
		#else:
			#prompt.text="Press [E] To Interact"
		
func set_ray_rotation(angle):
	ray.rotation = angle

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	pass
