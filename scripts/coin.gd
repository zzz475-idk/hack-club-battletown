extends Area2D;

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
var frame: int = 0;


func _physics_process(delta: float) -> void:
	var tween0: Tween = create_tween();
	var tween1: Tween = create_tween();
	var tween2: Tween = create_tween();
	var tween3: Tween = create_tween();
	tween0.set_trans(Tween.TRANS_ELASTIC);
	tween1.set_trans(Tween.TRANS_ELASTIC);
	tween2.set_trans(Tween.TRANS_ELASTIC);
	tween3.set_trans(Tween.TRANS_ELASTIC);
	if (frame == 0):
		tween0.tween_property(animated_sprite_2d, "position", Vector2(animated_sprite_2d.position.x, self.position.y + 16), 0.5);
		await(get_tree().create_timer(0.5).timeout);
		frame = 1;
	if (frame == 1):
		tween1.tween_property(animated_sprite_2d, "position", Vector2(animated_sprite_2d.position.x, self.position.y), 0.5);
		await(get_tree().create_timer(0.5).timeout);
		frame = 2;
	if (frame == 2):
		tween2.tween_property(animated_sprite_2d, "position", Vector2(animated_sprite_2d.position.x, self.position.y - 16), 0.5);
		await(get_tree().create_timer(0.5).timeout);
		frame = 3;
	if (frame == 3):
		tween3.tween_property(animated_sprite_2d, "position", Vector2(animated_sprite_2d.position.x, self.position.y), 0.5);
		await(get_tree().create_timer(0.5).timeout);
		frame = 0;


func _on_body_entered(body: Node2D) -> void:
	if (body.name == "player"):
		queue_free();
		Global.coins += 1;
		Input.start_joy_vibration(0, 0.64, 0.0, 0.1);
