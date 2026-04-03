extends CharacterBody2D

var direction = 1 
const SPEED = 150.0
const JUMP_VELOCITY = -400.0
@onready var ray_cast_2d: RayCast2D = $sprite/RayCast2D


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta


	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
		 
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	
	if ray_cast_2d.get_collider():
		var collider = ray_cast_2d.get_collider()
		if collider is StaticBody2D:
			collider.is_in_group("tembok")
			direction *=-1
			$sprite.scale.x *=-1
	if ! $sprite/RayCast2D2.get_collider():
		direction *=-1
		$sprite.scale.x *=-1
