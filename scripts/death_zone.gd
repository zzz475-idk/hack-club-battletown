extends Area2D;


@onready var player: CharacterBody2D = $"../../player";


func _on_body_entered(body: CharacterBody2D) -> void:
	if (body == player):
		Input.start_joy_vibration(0, 0.5, 1.0, 0.2);
