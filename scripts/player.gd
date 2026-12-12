extends CharacterBody2D

@export_category("Movement")
@export var move_speed: float = 200.0
@export var ground_acceleration: float = 1200.0
@export var ground_friction: float = 1600.0
@export var jump_velocity: float = -250.0
@export var jump_buffer_time: float = 0.12
@export var mega_jump_velocity: float = -400.0

@export_category("Abilities")
@export var dash_speed: float = 800.0

@onready var dash_timer: Timer = $DashTime
@onready var ability_cooldown_timer: Timer = $DashCooldownTime
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var speed_label: Label = get_node_or_null("Camera2D/SpeedLabel") as Label

var is_dashing := false
var ability_on_cooldown := false
var dash_direction := 1.0
var facing_direction := -1.0
var jump_buffer_remaining := 0.0


func _physics_process(delta: float) -> void:
	_handle_ability_input()
	_handle_movement(delta)
	move_and_slide()
	_update_presentation()


func _handle_ability_input() -> void:
	if is_dashing:
		return

	if Input.is_action_just_pressed("dash") and not ability_on_cooldown:
		_start_dash()

	if Input.is_action_just_pressed("mega-jump") and not ability_on_cooldown and is_on_floor():
		velocity.y = mega_jump_velocity
		_start_ability_cooldown()


func _handle_movement(delta: float) -> void:
	if Input.is_action_just_pressed("jump"):
		jump_buffer_remaining = jump_buffer_time
	else:
		jump_buffer_remaining = maxf(jump_buffer_remaining - delta, 0.0)

	if is_dashing:
		velocity = Vector2(dash_direction * dash_speed, 0.0)
		return

	if not is_on_floor():
		velocity += get_gravity() * delta

	if jump_buffer_remaining > 0.0 and is_on_floor():
		velocity.y = jump_velocity
		jump_buffer_remaining = 0.0

	var direction := Input.get_axis("move-left", "move-right")
	if direction != 0.0:
		facing_direction = signf(direction)
		velocity.x = move_toward(velocity.x, direction * move_speed, ground_acceleration * delta)
	else:
		velocity.x = move_toward(velocity.x, 0.0, ground_friction * delta)


func _start_dash() -> void:
	var input_direction := Input.get_axis("move-left", "move-right")
	dash_direction = signf(input_direction) if input_direction != 0.0 else facing_direction
	is_dashing = true
	dash_timer.start()


func _start_ability_cooldown() -> void:
	ability_on_cooldown = true
	ability_cooldown_timer.start()


func _update_presentation() -> void:
	if speed_label:
		speed_label.text = "Speed X: %d" % roundi(velocity.x)

	animated_sprite.flip_h = facing_direction > 0.0
	var target_animation: StringName
	if is_dashing:
		target_animation = "dash"
	elif not is_on_floor():
		target_animation = "jump" if velocity.y < 0.0 else "fall"
	elif not is_zero_approx(velocity.x):
		target_animation = "walk"
	else:
		target_animation = "idle"

	if animated_sprite.animation != target_animation:
		animated_sprite.play(target_animation)


func _on_dash_time_timeout() -> void:
	dash_timer.stop()
	is_dashing = false
	velocity.x = dash_direction * move_speed
	_start_ability_cooldown()


func _on_dash_cooldown_time_timeout() -> void:
	ability_cooldown_timer.stop()
	ability_on_cooldown = false
