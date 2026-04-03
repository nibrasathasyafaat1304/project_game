extends Area2D
@onready var label: Label = $Label
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var sprite_opend: Sprite2D = $Sprite2D2

var in_active = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sprite_opend.visible = false
	label.visible = false
	pass # Replace with function body.
	body_entered.connect(_body_enter)
	body_exited.connect(_body_exit)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if in_active :
		if Input.is_key_pressed(KEY_A) :
			oppened_chest()
	pass

func _body_enter(body:Node): if body.is_in_group("player"):
	label.visible = true
	in_active =true
	pass
	
func _body_exit(body:Node):
	label.visible = false
	in_active = false
	sprite_opend.visible = false
	pass
	
func oppened_chest():
	sprite_opend.visible = true
	
