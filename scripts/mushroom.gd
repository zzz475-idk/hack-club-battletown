extends Sprite2D;

@export var power: float;


func _on_area_2d_body_entered(body: CharacterBody2D) -> void:
	body.velocity.y = -(power);
	var tween: Tween = create_tween();
	tween.set_trans(Tween.TRANS_SINE);
	tween.tween_property(body, "velocity.y", 0, 0.25);
	if (body.name == "player"):
		body.jump_counts = 2;
		Input.start_joy_vibration(0, 0.5, 0.0, 0.25);
