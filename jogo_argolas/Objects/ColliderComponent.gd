class_name ColliderComponent
extends Area2D

signal slotted(ring_posi: Vector2, contact_point: Vector2)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	connect("area_entered", onCollision)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func onCollision(area: Area2D):
	if area.is_in_group("Ring"):
		var ring: Node2D = area.get_parent()
		var ring_manager: RingManager = ring
		
		var direction = ring.global_position.direction_to($"..".global_position)
		var contact_point = ring.global_position + direction * 150 #TODO esse 320 tá hard code, fazer ele pegar o tamanho da textura e dividir pela escala dps
		#print(contact_point)
		$"../../../Sprite2D".global_position = contact_point
		emit_signal("slotted", ring.global_position, contact_point)
		
		
	pass
