extends Node2D

@export var enemy_scene: PackedScene
@export var spawn_interval := 2.0

var timer: Timer

func _ready():
	timer = Timer.new()
	timer.wait_time = spawn_interval
	timer.autostart = true
	timer.one_shot = false
	add_child(timer)
	timer.timeout.connect(spawn_enemy)

func spawn_enemy():
	var enemy = enemy_scene.instantiate()
	var screen = get_viewport_rect().size
	enemy.position = Vector2(randi_range(100, 1040), -100)
	add_child(enemy)
