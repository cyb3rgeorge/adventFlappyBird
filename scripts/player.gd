extends CharacterBody2D

signal died
signal caught

const SPEED = 250.0
const GRAVITY = 1500.0
const FLAP_STRENGTH = -500.0

var started = false
var alive = true
var plume_time = 0.0

func _physics_process(delta: float) -> void:
	if not alive:
		return
	if Input.is_action_just_pressed("jump"):
		$AudioStreamPlayer2D.play()
		velocity.y = FLAP_STRENGTH
		started = true
		$Starship/Plume.show()
		plume_time = 0.5
	if not started:
		return
		
	plume_time = maxf(plume_time - delta, 0.0)
	if plume_time == 0.0:
		$Starship/Plume.hide()
	
	velocity.x = SPEED
	velocity.y += GRAVITY * delta
	move_and_slide()
	
	rotation = deg_to_rad(-90.0) + clampf(velocity.y / 1000.0, 0.2, 1.0)
	
	if get_slide_collision_count() > 0:
		var caught_arms = false

		for i in range(get_slide_collision_count()):
			var collision = get_slide_collision(i)
			var collider = collision.get_collider()

			if collider is Node:
				if collider.is_in_group("catch_arms"):
					caught_arms = true

		if caught_arms:
			win()
		else:
			die()

func die() -> void:
	if not alive:
		return

	alive = false
	died.emit()


func win() -> void:
	if not alive:
		return
		
	alive = false
	caught.emit()
