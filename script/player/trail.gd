extends Line2D

@onready var player : CharacterBody2D = $"../.."

@export var max_points := 20
@export var min_distance := 5.0

var last_point := Vector2.ZERO

func _ready() -> void:
	top_level = true

func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	
	var current_pos = player.global_position
	
	if points.is_empty() or current_pos.distance_to(last_point) > min_distance:
		add_point(current_pos)
		last_point = current_pos
	
	while get_point_count() > max_points:
		remove_point(0)
	
	if player.velocity == Vector2.ZERO and get_point_count() > 0:
		remove_point(0)
	
	
