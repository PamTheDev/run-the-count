extends CharacterBody2D


@export var speed = 300.0
@export var jump_velocity: float = -400.0
@export var gravity: Vector2 = Vector2(0.0, 980.0)

@onready var input_lock: bool = false
@onready var movement_lock: bool = false

func _physics_process(delta: float) -> void:
	air_logic(delta)
	
	var direction := Global.get_axis("move_left", "move_right", input_lock)
	if direction:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
	
	move_and_slide()

func air_logic(delta: float):
	if not is_on_floor():
		velocity += gravity * delta
	
	if Global.is_action_just_pressed("move_jump", input_lock) and is_on_floor():
		velocity.y = jump_velocity
