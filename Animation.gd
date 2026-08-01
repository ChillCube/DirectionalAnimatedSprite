@tool
extends Node2D
class_name DirectionalAnimationStateManager

@export_range(0,360) var direction_degrees : float = 0:
	set(value):
		direction_degrees = value;
		for child : DirectionalAnimatedSprite2D in get_children():
			child.direction_degrees = value;
@export var current_animation : int:
	set(value):
		current_animation = value;
		for child in get_children():
			child.visible = false;
		get_child(value).visible = true;

@export var moving_index : int = 2;
@export var idle_index : int = 1;
@export var talking_index : int = 0;

var original_direction : float;

func _ready() -> void:
	original_direction = direction_degrees;
	if get_parent() is TopDownCharacter:
		get_parent().connect("moving", _on_top_down_character_moving)
		get_parent().connect("stopped_moving", _on_top_down_character_stopped_moving)
	if get_parent() is InteractableNode:
		get_parent().connect("interacted_with", _on_interacted_with)
		get_parent().connect("interaction_ended", _on_interaction_ended)
	for child in get_children():
		if child is not DirectionalAnimatedSprite2D:
			push_error("All children of DirectionalAnimationStateManager have to be DirectionalAnimatedSprite2D")

func look_towards(pos : Vector2):
	var current_pos = get_global_transform().get_origin()
	var direction = (pos - current_pos).normalized()
	
	var angle_degrees = rad_to_deg(direction.angle())
	if angle_degrees < 0:
		angle_degrees += 360
	
	direction_degrees = angle_degrees

func _on_top_down_character_moving(direction_and_speed : Vector2):
	look_towards(direction_and_speed + global_position)
	current_animation = moving_index;

func _on_top_down_character_stopped_moving():
	current_animation = idle_index;

func _on_interacted_with(body : Node2D):
	look_towards(body.global_position);
	current_animation = talking_index;

func _on_interaction_ended():
	direction_degrees = original_direction;
	current_animation = idle_index;
