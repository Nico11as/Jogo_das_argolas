extends Node2D

@onready var ball: Sprite2D = $Bolinha
@onready var collider_component: ColliderComponent = $Bolinha/Area2D
@onready var center: Node2D = $Centro

var slotted: bool = true
#var 


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	collider_component.connect("slotted", changeRings)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if Input.is_action_just_pressed("Left"):
		slotted = false
	
	if slotted:
		rotation += 2 * delta
	if !slotted:
		var dir = ((ball.global_position - global_position).normalized())
		ball.global_position += dir * 20
	pass

func changeRings(ring_posi: Vector2, contact_point: Vector2):
	if slotted: return
	
	center.global_position = ring_posi
	#var player_last_position: Vector2 = ball.global_position
	
	global_position = center.global_position
	center.global_position = contact_point
	ball.global_position = contact_point
	
	slotted = true
	pass
