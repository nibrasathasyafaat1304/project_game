extends StaticBody2D
@export var kunci : String = "pintu1"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("add_key"):
		if body.key_collected.has(kunci):
			body.key_collected.erase(kunci)
			print("open door :", kunci)
			queue_free()
	pass # Replace with function body.
