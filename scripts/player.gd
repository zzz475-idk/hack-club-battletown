extends CharacterBody2D;

#nodes
@onready var jump_buffer_timer: Timer = $"jump buffer timer";
@onready var animation_player: AnimationPlayer = $AnimationPlayer;

#variables
@export var speed: float;
@export var jump_power: float;
@export var gravity: float;
var can_move: bool = true;
var can_jump: bool = true


func _ready() -> void:
	pass


func _physics_process(delta: float) -> void:
	walking(delta);
	jumping(delta);
	falling(delta);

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
	
	if (Input.is_action_just_pressed("ui_up")):
		if (can_move == true):
			if (can_jump == true):
				velocity.y = -(jump_power);

func falling(delta: float) -> void:
	if (!(is_on_floor())):
		velocity.y += gravity * delta;
	if (is_on_floor()):
		jump_buffer_timer.start();

#signals
func _on_jump_buffer_timer_timeout() -> void:
	can_jump = false;
	print(" el jordna és kek")
