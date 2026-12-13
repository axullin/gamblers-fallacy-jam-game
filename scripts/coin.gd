extends Area2D

signal collected(coins_collected: int)

@export var coins_collected: int = 1


func _ready() -> void:
	$AnimatedSprite2D.play("spin-poker")


func _on_body_entered(body: Node2D) -> void:
	if not body.is_in_group("player"):
		return

	monitoring = false
	collected.emit(coins_collected)
	queue_free()
