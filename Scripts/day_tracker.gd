extends Node


@export var duration_of_day = 7 * 60 
@export var day_tracker = 1
var time:float = duration_of_day * 0.3


var day_phase_time = duration_of_day * 0.3
var night_phase_time = duration_of_day * 0.8

enum phase { DAY, NIGHT }

@onready var time_label = %Time
var canvas_modulate : CanvasModulate
@onready var animation_player = $AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func set_canvas_modulate(node : CanvasModulate):
	canvas_modulate = node

func next_day():
	day_tracker += 1
	
	
func day_fraction(number : float):
	return duration_of_day * number

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	time += delta
	
	if time < day_fraction(0.1):
		animation_player.play("warning")
		
	elif  time > day_fraction(0.7):
		animation_player.play("warning")
	else:
		animation_player.play("reset")
		
	
	time_label.text = pretty_time(time)
	
	var fraction_of_day = (fmod(time , duration_of_day) / duration_of_day)
	var value = (sin(2 * PI * fraction_of_day ) + 1.0) / 2.0
	call_deferred("set_modulate_color", value)
	
func set_modulate_color(value : float):
	canvas_modulate.color = canvas_modulate.gradient.gradient.sample(value)
	
func pretty_time(time):
	print(time)
	var hours = int((fmod(time , duration_of_day) / duration_of_day) * 24)
	var minutes = int(((fmod(time , duration_of_day) / duration_of_day) * 24 - hours) * 60)
	minutes = minutes - (minutes % 5)
	
	return "%0*d : %0*d" % [2, hours, 2, minutes]
	return str(hours) + ":" + str(minutes)
