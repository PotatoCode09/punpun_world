extends CharacterBody2D

@onready var anim = $AnimatedSprite2D
@onready var walking = $walking
const SPEED = 200.0

func _ready():
	walking.play()
		
func _physics_process(delta):
	var lateral = Input.get_axis("left", "right")
	if lateral:
		velocity.x = lateral * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	var vertical = Input.get_axis("up", "down")
	if vertical:
		velocity.y = vertical * SPEED
	else:
		velocity.y = move_toward(velocity.x, 0, SPEED)
		
	if velocity.length() > 0:
		velocity = velocity.normalized() * SPEED
		
	if velocity != Vector2.ZERO:
		if !walking.is_playing():
			walking.play()
		anim.play("walking_animation")
		if Input.is_action_pressed("left"):
			anim.set_flip_h(true)
		elif Input.is_action_pressed("right"):
			anim.set_flip_h(false)
	else:
		anim.play("idle_animation")
		walking.stop()
		
	move_and_slide()
