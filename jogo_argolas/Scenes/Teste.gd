extends Node2D

var circle_middle
var player_last_posi

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	circle_middle = $"../Circulo".global_position
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed("ui_accept"):
		var dir = ((global_position - $Player.global_position).normalized())
		$Player.global_position += -dir * 20 # Faz a bolinha voar na direção correta
	if Input.is_action_pressed("ui_left"):
		get_tree().reload_current_scene()
	if Input.is_action_pressed("ui_right"):
		rotation += 2 * delta
	
	if Input.is_action_just_pressed("Right"):
		player_last_posi = $Player.global_position
		position = $"../Circulo2".position
		$Player.global_position = player_last_posi
		
	if Input.is_action_just_pressed("Left"):
		player_last_posi = $Player.global_position
		position = $"../Circulo".position
		$Player.global_position = player_last_posi
	
	pass
