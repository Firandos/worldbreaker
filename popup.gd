extends Popup

var label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func won() -> void:
	label = get_node("Label")
	label.text = "You won!"
	popup_centered_clamped()
	pass
	
func lost() -> void:
	label = get_node("Label")
	label.text = "You lost :("
	popup_centered_clamped()
	pass
