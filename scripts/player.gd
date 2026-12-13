extends CharacterBody2D
# Im sorry im writing in polish 
# Tutaj eksportowalem zeby latwiej sie testowalo (nie trzeba) wienc usune zeby bylo latwiej zrozumiec
# Prendkosc
var move_speed: float = 200.0
# Jak bardzo sie slizgasz
var ground_acceleration: float = 1200.0
# Jak szybko sie zatrzymujesz
var ground_friction: float = 1600.0
# Jak wysoko skaczesz
var jump_velocity: float = -250.0
# Buffer window 
var jump_buffer_time: float = 0.12
# Jak wysoki jest mega jump
var mega_jump_velocity: float = -400.0
# Jak szybki jest dash
var dash_speed: float = 800.0

# Importowanie innych node'ow
@onready var dash_timer: Timer = $DashTime
@onready var dash_cooldown_timer: Timer = $DashCooldownTime
@onready var mega_jump_cooldown_timer: Timer = $MegaJumpCooldownTime
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

# Do cooldownow (:= wybiera typ vara za ciebie (bool, str, int, float))
var is_dashing := false	
var dash_on_cooldown := false
var mega_jump_on_cooldown := false
# w ktora strone dashujesz i jestes zwrocony
var dash_direction := 1.0
var facing_direction := -1.0
# Dlugosc buffera
var jump_buffer_remaining := 0.0


func _physics_process(delta: float) -> void:
	# Tutaj wszystkie opcje dajemy żeby dzialaly kazda klatke
	_handle_ability_input()
	_handle_movement(delta)
	move_and_slide()
	_update_animation()
	# Sprawdzamy czy gracz dashuje i jak jest to nie robimy dalej funkcji
	if is_dashing:
		return

	# Jeśli nie ma cooldownu i wcisnales to dashujesz
	if Input.is_action_just_pressed("dash") and not dash_on_cooldown:
		_start_dash()
	# Jesli nie ma cooldownu i jestesmy na podlodze i wcisnelismy to mega jump
	if Input.is_action_just_pressed("mega-jump") and not mega_jump_on_cooldown and is_on_floor():
		velocity.y = mega_jump_velocity
		_start_mega_jump_cooldown()

func _handle_movement(delta: float) -> void:

	var direction := Input.get_axis("move-left", "move-right")
	if direction != 0.0:
		facing_direction = signf(direction)
		velocity.x = move_toward(velocity.x, direction * move_speed, ground_acceleration * delta)
	else:
		velocity.x = move_toward(velocity.x, 0.0, ground_friction * delta)

	# Jump buffer jej
	if Input.is_action_just_pressed("jump"):
		jump_buffer_remaining = jump_buffer_time
	else:
		jump_buffer_remaining = maxf(jump_buffer_remaining - delta, 0.0)

	if jump_buffer_remaining > 0.0 and is_on_floor():
		velocity.y = jump_velocity
		jump_buffer_remaining = 0.0

	# Jesli dashujesz, dashujesz xd
	if is_dashing:
		velocity = Vector2(dash_direction * dash_speed, 0.0)
		return

	# Grawitacja
	if not is_on_floor():
		velocity += get_gravity() * delta



func _start_dash() -> void:
	# Sprawdzic w ktora strone jestesmy obroceni
	var input_direction := Input.get_axis("move-left", "move-right")
	# Na podstawie w ktora strje nam w ktora strone jestesmy obrocenione idziemy i tam dashujemy (signf da
	# I jak nie idziemy w żadną stronę, bierzemy facing_direction z _handle_movement i dashujemy w tamta strone
	dash_direction = signf(input_direction) if input_direction != 0.0 else facing_direction
	is_dashing = true
	dash_timer.start()

func _update_animation() -> void:
	# Obracamy się gdzie patrzymy (jeśli facing_direction jest nieprawdziwe to daje -1 a jak jest prawdziwe to 1)
	animated_sprite.flip_h = facing_direction > 0.0

	if is_dashing:
		animated_sprite.play("dash")

	elif not is_on_floor():
		if velocity.y < 0.0:
			animated_sprite.play("jump")
		else:
			animated_sprite.play("fall")

	elif velocity.x != 0:
		animated_sprite.play("walk")
	else:
		animated_sprite.play("idle")

# Abilitki
func _handle_ability_input() -> void:
	# Sprawdzamy czy gracz dashuje i jak jest to nie robimy dalej funkcji
	if is_dashing:
		return

	# Jeśli nie ma cooldownu i wcisnales to dashujesz
	if Input.is_action_just_pressed("dash") and not dash_on_cooldown:
		_start_dash()
	# Jesli nie ma cooldownu i jestesmy na podlodze i wcisnelismy to mega jump
	if Input.is_action_just_pressed("mega-jump") and not mega_jump_on_cooldown and is_on_floor():
		velocity.y = mega_jump_velocity
		_start_mega_jump_cooldown()

# Cooldowny
func _start_dash_cooldown() -> void:
	# Zaczynamy cooldown timer i dajemy ze dash jest na cooldownie
	dash_on_cooldown = true
	dash_cooldown_timer.start()

func _start_mega_jump_cooldown() -> void:
	# To samo tylko z mega jumpem
	mega_jump_on_cooldown = true
	mega_jump_cooldown_timer.start()

# Koniec cooldownow
func _on_dash_time_timeout() -> void:
	dash_timer.stop()
	is_dashing = false
	velocity.x = facing_direction * move_speed
	_start_dash_cooldown()

func _on_dash_cooldown_time_timeout() -> void:
	dash_cooldown_timer.stop()
	dash_on_cooldown = false

func _on_mega_jump_cooldown_time_timeout() -> void:
	mega_jump_cooldown_timer.stop()
	mega_jump_on_cooldown = false
