extends CharacterBody2D;

#nodes
@onready var jump_buffer_timer: Timer = $"jump buffer timer";
@onready var animations: AnimatedSprite2D = $animations;
@onready var camera_2d: Camera2D = $Camera2D;
@onready var ray_cast_2d: RayCast2D = $RayCast2D;


#variables
@export var speed: float;
@export var jump_power: float;
@export var gravity: float;
@export var camera_limit_left: int = -10000000;
@export var camera_limit_right: int = 10000000;
@export var camera_limit_top: int = -10000000;
@export var camera_limit_bottom: int = 10000000;
var pressing_jump: bool = false;
var jump_counts: int = 2;
var can_move: bool = true;
var can_jump: bool = true
var landed: bool = true;


func _ready() -> void:
	camera_limiter();


func _physics_process(delta: float) -> void:
	walking(delta);
	jumping(delta);
	falling(delta);
	animation();

#my functions
func walking(delta: float) -> void:
	move_and_slide();
	
	#moveing left
	if (Input.is_action_pressed("ui_left")):
		if (can_move == true):
			velocity.x = -(speed) * delta;
	#moveing right
	elif (Input.is_action_pressed("ui_right")):
		if (can_move == true):
			velocity.x = speed * delta;
	#moveing isn't true?
	else:
		velocity.x = 0;

func jumping(delta: float) -> void:
	if (is_on_floor()):
		if (can_move == true):
			can_jump = true;
		
	if (ray_cast_2d.get_collider() == $".."):
		jump_counts = 2;
	
	if (Input.is_action_just_pressed("ui_up")):
		pressing_jump = true;
		await(get_tree().create_timer(0.1).timeout);
		pressing_jump = false;
		
	if (pressing_jump == true):
		pressing_jump = false;
		if (can_move == true):
			if (can_jump == true):
				if (jump_counts != 0):
					velocity.y = -(jump_power) * delta;
					Input.start_joy_vibration(0, 0.7, 0.0, 0.1);
					jump_counts -= 1;

func falling(delta: float) -> void:
	if (!(is_on_floor())):
		velocity.y += gravity * delta;
		landed = false;
	if (is_on_floor()):
		if (jump_counts <= 0):
			jump_buffer_timer.start();
		landed = true;
	if (velocity.y > 96):
		Input.start_joy_vibration(0, 0.1, 0.0, 0.1)

func animation() -> void:
	#when goin left
	if (velocity.x < 0):
		animations.play("move");
		animations.flip_h = true;
	elif (velocity.x > 0):
		animations.play("move");
		animations.flip_h = false;
	else:
		animations.play("idle");

func camera_limiter() -> void:
	camera_2d.limit_left = camera_limit_left;
	camera_2d.limit_right = camera_limit_right;
	camera_2d.limit_bottom = camera_limit_bottom;
	camera_2d.limit_top = camera_limit_top;

#signals
func _on_jump_buffer_timer_timeout() -> void:
	can_jump = false;
	
