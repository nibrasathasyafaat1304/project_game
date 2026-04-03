extends CharacterBody2D

@export var max_hp = 100

var key_collected : Array
var hp = 100
const SPEED = 300.0
const JUMP_VELOCITY = -800.0
var melompat = 0

var const_pulls = 200

func _ready() -> void:
	await get_tree().current_scene.ready
	reset_bar()
	
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and melompat < 2:
		velocity.y = JUMP_VELOCITY
		melompat += 1
		print("lompat :", melompat)
	elif is_on_floor():
		melompat = 0

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	for i in get_slide_collision_count():
		var collider = get_slide_collision(i)
		if collider.get_collider() is RigidBody2D:
			collider.get_collider().apply_central_impulse(-collider.get_normal()* const_pulls)
		if collider is CharacterBody2D:
			if collider.is_in_group("enemy"):
				take_damage(20)
				velocity+= collider.velocity
		print(collider)

func add_key(knci : String):
	key_collected.append(knci)

func reset_bar():
	GLOBAL.change_hp_bar(hp)

func take_damage(amount:int):
	if hp> 0 :
		hp-= amount
		GLOBAL.change_hp_bar(hp)
