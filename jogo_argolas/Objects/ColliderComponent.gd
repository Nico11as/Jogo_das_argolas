class_name ColliderComponent
extends Area2D

signal slotted(ring_posi: Vector2)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	connect("area_entered", onCollision)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func onCollision(area: Area2D):
	if area.is_in_group("Ring"):
		var ring = area.get_parent()
		var ring_manager: RingManager = ring
		
		emit_signal("slotted", ring.global_position)
		
		
	pass
