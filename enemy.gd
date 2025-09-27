extends CharacterBody2D

func _ready():
	velocity.x = 1000

func _physics_process(delta: float) -> void:
	if randi_range(0, 1000) == 500:
		velocity.x = -velocity.x
	move_and_slide()
