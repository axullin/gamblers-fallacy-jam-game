extends Node2D
# To powinien byc sklep, ale jak nie zdazymy to nie trzeba

const EXIT_POSITION := Vector2(350, 112)
const EXIT_DISTANCE := 50.0

@onready var player: CharacterBody2D = $Player
@onready var prompt: Label = $CanvasLayer/Prompt
@onready var coin_count: Label = $CanvasLayer/CoinCount


func _ready() -> void:
	coin_count.text = "Coins: %d" % get_tree().root.get_meta("global_coins", 0)


func _process(_delta: float) -> void:
	var near_exit := player.global_position.distance_to(EXIT_POSITION) <= EXIT_DISTANCE
	prompt.text = "F - Leave Shop" if near_exit else ""
	if near_exit and Input.is_action_just_pressed("interact"):
		# To zmienic jak bedziemy miec dalej levele
		get_tree().change_scene_to_file("res://scenes/game.tscn")
