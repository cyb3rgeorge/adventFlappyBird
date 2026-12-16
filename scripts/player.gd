extends CharacterBody2D

signal died

const SPEED = 250.0
const GRAVITY = 1500.0
const FLAP_STRENGTH = -500.0

var started = false
var alive = true

func _physics_process(delta: float) -> void:
	if not alive:
		return
	if Input.is_action_just_pressed("jump"):
		velocity.y = FLAP_STRENGTH
		started = true
		$Starship/Plume.show()
		await get_tree().create_timer(2.0).timeout
		$Starship/Plume.hide()
	if not started:
		return
		
	velocity.x = SPEED
	velocity.y += GRAVITY * delta
	move_and_slide()
	
	$Starship.rotation = clampf(velocity.y / 1000.0, 0.2, 1.0)

	if get_slide_collision_count() > 0:
		die()

func die() -> void:
	alive = false
	died.emit()
