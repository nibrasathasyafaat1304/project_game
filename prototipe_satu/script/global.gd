extends Node
class_name Global_b


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func change_hp_bar(amount:int):
	get_tree().current_scene.get_node("CanvasLayer/ProgressBar").change_hp_bar(amount)
