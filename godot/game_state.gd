extends Node

const SAVE_PATH = "user://save.json"
var tokens = 0
signal tokens_changed(new_tokens: float)
var SHOP := [
	{"id": "gpu", "name": "GPU", "base cost": 10, "rate": 3.0, "count": 0},
]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	add_tokens(total_rate()/60 * delta)
	
#func _on_button_pressed(power: int) -> void:
func add_tokens(amount: float):
	tokens+=amount
	tokens_changed.emit(tokens);

func total_rate() -> float:
	var total = 0
	for item in SHOP:
		total+=item["count"] * item["rate"]
	return total

func get_item(id: String) -> Dictionary:
	for item in SHOP:
		if item.id == id:
			return item
	return {}

func cost(item: Dictionary):
	return item["base cost"]*pow(1.15, item["count"])
	
func buy(item_id: String):
	var item = get_item(item_id)
	var price = cost(item)
	if tokens >= price:
		item["count"] +=1
		add_tokens(-price)
	else:
		return
		
func save_game():
	var counts = {}
	for item in SHOP:
		counts[item.id] = item.count
	var data = {"tokens": tokens, "counts": counts}
	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	file.store_string(JSON.stringify(data))

func load_game():
	if not FileAccess.file_exists(SAVE_PATH):
		return
	var data = JSON.parse_string(FileAccess.get_file_as_string(SAVE_PATH))
	if data == null:
		return
	tokens = data.get("tokens", 0.0)
	for item in SHOP:
		item.count = int(data.get("counts", {}).get(item.id, 0))
	tokens_changed.emit(tokens)

func _notification(what):
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		save_game()
