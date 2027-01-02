extends Sprite2D
@onready var slaming:bool = false
const HAND_FIST = preload("uid://csu7gn2rxrvre")
const HAND = preload("uid://s212bhm781o4")
@onready var hand: Sprite2D = $"."
@onready var player: CharacterBody2D = $"../../player"

@onready var player_pos_x :int =751
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if slaming == true:
		hand.texture =HAND_FIST
	else :
		hand.texture =HAND
	if Input.is_action_just_pressed("w(jump)") and not slaming :
		attack_mode()
		slaming = true
		await get_tree().create_timer(1).timeout
		slaming = false
		
func attack_mode():
	await get_tree().create_timer(0.2).timeout
	player_pos_x = player.global_position.x +30
	var tween = create_tween()
	tween.set_ease(Tween.EASE_IN_OUT)
	tween.set_trans(Tween.TRANS_SPRING)
	tween.set_loops()
	tween.tween_property(hand,"position",Vector2(player_pos_x,85),0.5)
