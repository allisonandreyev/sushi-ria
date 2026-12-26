extends Button

#@onready var click : Button = $Prompt
var power = 1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pressed.connect(func(): _on_button_pressed(power))
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _on_button_pressed(amt: int):
	GameState.add_tokens(amt)
	
