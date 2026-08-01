@tool
extends AnimatedSprite2D
class_name DirectionalAnimatedSprite2D

@export_range(0, 360) var direction_degrees : float = 0.0:
	set(value):
		direction_degrees = fmod(value, 360)
		if direction_degrees < 0:
			direction_degrees += 360
		update_animation()

@export_group("Animations")
@export var back : String = "Back"
@export var back_side : String = "BackSide"
@export var front : String = "Front"
@export var front_side : String = "FrontSide"
@export var side : String = "Side"


func look_towards(pos : Vector2):
	var current_pos = get_global_transform().get_origin()
	var direction = (pos - current_pos).normalized()
	
	var angle_degrees = rad_to_deg(direction.angle())
	if angle_degrees < 0:
		angle_degrees += 360
	
	direction_degrees = angle_degrees

func update_animation():
	# More precise 8-direction mapping
	var angle = direction_degrees
	
	if angle >= 337.5 or angle < 22.5:
		# Right
		play_side_animation(false)
	elif angle >= 22.5 and angle < 67.5:
		# Down-Right
		play_front_side_animation(false)
	elif angle >= 67.5 and angle < 112.5:
		# Down
		play_front_animation(false)
	elif angle >= 112.5 and angle < 157.5:
		# Down-Left
		play_front_side_animation(true)
	elif angle >= 157.5 and angle < 202.5:
		# Left
		play_side_animation(true)
	elif angle >= 202.5 and angle < 247.5:
		# Up-Left
		play_back_side_animation(true)
	elif angle >= 247.5 and angle < 292.5:
		# Up
		play_back_animation(false)
	else: # 292.5 to 337.5
		# Up-Right
		play_back_side_animation(false)


func play_side_animation(flip: bool):
	if side and side.length() > 0:
		play(side)
		flip_h = flip
		flip_v = false


func play_front_side_animation(flip: bool):
	if front_side and front_side.length() > 0:
		play(front_side)
		flip_h = flip
		flip_v = false
	else:
		play_front_animation(flip)


func play_front_animation(flip: bool):
	if front and front.length() > 0:
		play(front)
		flip_h = flip
		flip_v = false


func play_back_side_animation(flip: bool):
	if back_side and back_side.length() > 0:
		play(back_side)
		flip_h = flip
		flip_v = false
	else:
		play_back_animation(flip)


func play_back_animation(flip: bool):
	if back and back.length() > 0:
		play(back)
		flip_h = flip
		flip_v = false


func _ready():
	update_animation()
