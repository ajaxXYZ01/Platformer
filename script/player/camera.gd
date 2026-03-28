extends Camera2D

@onready var player : CharacterBody2D = $".."

# ---- Horizontal look-ahead ----
@export var look_ahead_x : float
@export var look_smooth_x : float = 1.0

# ---- Vertical look-ahead ----
@export var look_ahead_y : float
@export var fall_threshold : float
@export var rise_threshold : float
@export var look_smooth_y : float = 1.0

# ---- Vertical margins (deadzone) ----
@export var top_margin : float
@export var bottom_margin : float

@export var follow_speed : float = 1.0

var look_offset := Vector2.ZERO

func _process(delta: float) -> void:
	
	var target = global_position
	
	# ================================
	# HORIZONTAL (no margin)
	# ================================
	
	var input_dir = player.last_horizonal_direction
	
	if input_dir != 0:
		look_offset.x = lerp(look_offset.x, input_dir * look_ahead_x, look_smooth_x * delta)
	else:
		look_offset.x = lerp(look_offset.x, 0.0, look_smooth_x * delta)
	
	target.x = player.global_position.x
	
	# ================================
	# VERTICAL (with margins)
	# ================================
	
	var diff_y = player.global_position.y - global_position.y
	
	if diff_y > bottom_margin:
		target.y = player.global_position.y - bottom_margin
	elif diff_y < -top_margin:
		target.y = player.global_position.y + top_margin
	else:
		target.y = global_position.y # stay still inside margins
	
	# ================================
	# VERTICAL LOOK-AHEAD (velocity-based)
	# ================================
	
	if player.velocity.y > fall_threshold:
		look_offset.y = lerp(look_offset.y, look_ahead_y, look_smooth_y * delta)
	elif player.velocity.y < rise_threshold:
		look_offset.y = lerp(look_offset.y, -look_ahead_y, look_smooth_y * delta)
	else:
		look_offset.y = lerp(look_offset.y, 0.0, look_smooth_y * delta)
	
	# ================================
	# APPLY OFFSET
	# ================================
	
	target += look_offset
	
	# ================================
	# FINAL SMOOTH FOLLOW
	# ================================
	
	global_position = global_position.lerp(target, follow_speed * delta)
	
