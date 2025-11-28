extends Area2D

@export var speed: float = 75.0
@export var patrol_points: Array[Marker2D] = []

var current_target_index: int = 0

func _ready():
	body_entered.connect(_on_body_entered)
	if patrol_points.is_empty():
		set_physics_process(false)

func _physics_process(delta: float):
	if patrol_points.size() > 0:
		var target_position = patrol_points[current_target_index].global_position
		global_position = global_position.move_toward(target_position, speed * delta)

		if global_position.distance_to(target_position) < 1.0:
			current_target_index = (current_target_index + 1) % patrol_points.size()

func _on_body_entered(body):
	if body.is_in_group("player"):
		get_tree().change_scene_to_file("res://scenes/DefeatScreen.tscn")