extends CanvasLayer;



@onready var transition_rect: ColorRect = $"transition rect";

@onready var animation: AnimatedSprite2D = $animation;
@export var start_screen: PackedScene;
@export var transition_length: float = 1;


func _on_animation_animation_finished() -> void:
	var tween: Tween = create_tween();
	tween.set_trans(Tween.TRANS_SPRING);
	tween.tween_property(transition_rect, "color", Color(), transition_length);
	await(get_tree().create_timer(transition_length).timeout);
	if (start_screen != null):
		get_tree().change_scene_to_packed(start_screen);
	else:
		print("there is no { start scene } found");
