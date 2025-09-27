extends CharacterBody2D

@onready var spr: AnimatedSprite2D = $H1

func  _physics_process(delta: float) -> void:
	var dir = Vector2(Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left"),Input.get_action_strength("ui_down")-Input.get_action_strength("ui_up"))
	velocity = dir * delta * 40000
	move_and_slide()
	if dir.is_zero_approx():
		spr.frame = 0
	else:
		spr.frame = 1
