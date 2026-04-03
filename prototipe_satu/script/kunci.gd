extends Area2D

@export var nama_kunci : String = "pintu1"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		
		if body.has_method("add_key"):
			body.add_key(nama_kunci)
			queue_free()
			print("koleksi kunci :", nama_kunci)
	pass # Replace with function body.
