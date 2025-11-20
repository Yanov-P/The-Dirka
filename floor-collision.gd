extends Node
	
@export var player: Node3D
@export var player_instance: Player

const circle_points_amount := 10
const floor_radius := 500
	
func _physics_process(delta: float) -> void:
	adjust_collider()
	
func adjust_collider() -> void:
	var center := player.transform.origin
	
	var player_size := player_instance.size
	var radius := player_size / 2
	
	var inner_circle := generate_circle_points(center, radius, circle_points_amount)
	var outer_circle := generate_circle_points(center, floor_radius * player_size, circle_points_amount, true)
	
	var player_generated_polygon := PackedVector2Array([])
	player_generated_polygon.append_array(inner_circle)
	player_generated_polygon.append_array(outer_circle)
	
	($FloorCollisionPolygon as CollisionPolygon3D).polygon = player_generated_polygon

func packed_vector2_to_packed_vector3(items: PackedVector2Array) -> PackedVector3Array:
	var res := PackedVector3Array([])
	for item in items:
		res.append(vector2_to_vector3(item))
	return res
	
func vector2_to_vector3(item: Vector2) -> Vector3:
	return Vector3(item.x, 0, item.y)
	
func generate_circle_points(origin: Vector3, radius: float, quantity: int, reverse: bool = false) -> PackedVector2Array:
	var res:= PackedVector2Array([])
	var angle = 2*PI / quantity;
	var direction = -1 if reverse else 1 
	for i in quantity:
		var index = direction * i
		res.append(Vector2(origin.x + radius * sin(angle * index), origin.z + radius * cos(angle * index)));
	#if reverse:
	res[quantity - 1] = Vector2(origin.x + radius * sin(2*PI), origin.z + radius * cos(2*PI))
	return res
	

	
