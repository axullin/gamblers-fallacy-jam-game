extends CharacterBody2D

@onready var dash_time: Timer = $"dash time"
@onready var dash_cooldown_time: Timer = $"dash cooldown time"
#timery od dashu

var gravity_enabled = true
var dash := false
var dash_cooldown = false
#vary od funkcji dash

var SPEED = 300.0 #po zmianie prędkości zmień linijki nr. 47,50,53 
const JUMP_VELOCITY = -400.0


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor() and gravity_enabled:#gravity_enabled jest od dashu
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

	move_and_slide()#nie usuwać!!!

#wszystko na dOł jest od dashu
	if Input.is_action_just_pressed("dash") and not dash_cooldown: #aktywacja dashu pod przyciskiem "e"
		dash=true
		$"dash time".start() 
		print("start dash")

	if dash: #co robi dash
		gravity_enabled = false
		velocity.y = 0

	if dash_cooldown:#prędkość postaci po dashu
		SPEED = 150 # podziel razy dwa 

	if not dash_cooldown:#powrót do normalnej prędkośći
		SPEED = 300 #daj tą samą 

	if not $"dash time".is_stopped(): #prędkość dashu
		SPEED = 900 #daj razy trzy 

func _on_dash_time_timeout() -> void: #koniec dashu
	gravity_enabled = true
	if dash:
		print("stop dash")
		dash = false
	dash_cooldown = true
	$"dash cooldown time".start()
	$"dash time".stop()

func _on_dash_cooldown_time_timeout() -> void: #cooldown dashu
	if dash_cooldown:
		print("stop dash cooldown")
		dash_cooldown = false
	$"dash cooldown time".stop()

#prędkość gracza na ekranie
@onready var speed_label = $"speed label"

func _process(delta):
	speed_label.text = "Speed X: " + str(roundi(velocity.x))
