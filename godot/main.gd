extends Node2D

var shop_buttons={}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameState.tokens_changed.connect(_on_tokens_changed)
	for item in GameState.SHOP:
		var b = Button.new()
		b.pressed.connect(GameState.buy.bind(item.id))
		$Shop.add_child(b)
		shop_buttons[item.id]=b
	update_shop()

func update_shop():
	for item in GameState.SHOP:
		var price=GameState.cost(item)
		var b=shop_buttons[item.id]
		b.text = "%s (%d)" % [item.name, price]
		b.disabled=GameState.tokens<price
			
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _on_tokens_changed(amount: int):
	#GameState.add_tokens(amount);
	$VBoxContainer/Label.text = "Tokens: %.f" % GameState.tokens
	update_shop()

#func buy(item_id: String):
#	GameState.buy(item_id)
#	"%s (%d)" % [name, GameState.cost(GameState.get_item(name))];
	
	
