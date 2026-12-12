extends CharacterBody2D

# timery od dashu
@onready var dash_time: Timer = $"DashTime"
@onready var dash_cooldown_time: Timer = $"DashCooldownTime"
# prędkość gracza na ekranie
@onready var speed_label = $SpeedLabel
# animacja
@onready var animated_sprite = $AnimatedSprite2D


var gravity_enabled = true
var dash = false
var dash_cooldown = false
#vary od funkcji dash

var mega_jump = false

var SPEED = 200.0 #po zmianie prędkości zmień linijki nr. 47,50,53 
var JUMP_VELOCITY = -250


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor() and gravity_enabled: # gravity_enabled jest od dashu
		velocity += get_gravity() * delta

		
	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide() # nie usuwać!!!

# wszystko na dół jest od dashu
	if Input.is_action_just_pressed("dash") and not dash_cooldown: # aktywacja dashu pod przyciskiem "e"
		dash=true
		dash_time.start() 
		print("start dash")

	if dash: # co robi dash
		gravity_enabled = false
		velocity.y = 0

	if dash_cooldown: # prędkość postaci po dashu
		SPEED = 100 # podziel razy dwa 

	if not dash_cooldown:# powrót do normalnej prędkośći
		SPEED = 200 # daj tą samą 

	if not dash_time.is_stopped(): # prędkość dashu
		SPEED = 800 # daj razy trzy 

	# mega jump
	if Input.is_action_just_pressed("mega jump") and not dash_cooldown and is_on_floor():
		mega_jump = true

	if mega_jump: 
		JUMP_VELOCITY = -400
		velocity.y = JUMP_VELOCITY
		print("mega jump")
		JUMP_VELOCITY =-250
		if is_on_floor() and velocity.y == 0:
			$DashCooldownTime.start()
			dash_cooldown = true
		mega_jump = false

	# Wyswietlenie prendkosci
	speed_label.text = "Speed X: " + str(roundi(velocity.x))

	# animacja chodzenia
	if is_on_floor() and not velocity.x == 0:
		animated_sprite.play("walk") 
	if velocity.x == 0 and velocity.y == 0:
		animated_sprite.play("idle")

	# animacja skakania
	if Input.is_action_pressed("ui_accept"):
		animated_sprite.play("jump")
		print("jump")

	# animacja spadania
	if not is_on_floor() and not Input.is_action_pressed("ui_accept") and velocity.y > 0:
		animated_sprite.play("fall")
		print("fall")

	# animacja dashu
	elif  Input.is_action_pressed("dash") and not dash_cooldown:
		animated_sprite.play("dash animation")
		print("dash animation")

	# animacja mega jump
	if Input.is_action_pressed("mega jump"):
		animated_sprite.play("mega jump")

	# kierunek animacji
	if Input.is_action_pressed("ui_right"):
		$AnimatedSprite2D.flip_h = true
	elif Input.is_action_pressed("ui_left"):
		$AnimatedSprite2D.flip_h = false

func _on_dash_time_timeout() -> void: # koniec dashu
	gravity_enabled = true
	if dash:
		print("stop dash")
		dash = false
	dash_cooldown = true
	$"DashCooldownTime".start()
	$"DashTime".stop()



func _on_dash_cooldown_time_timeout() -> void: # cooldown dashu
	if dash_cooldown:
		print("stop dash cooldown")
		dash_cooldown = false
	$"DashCooldownTime".stop()
