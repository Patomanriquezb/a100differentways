extends Timer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _save_game():
	var save_data = { "inventory": $"../inventory"._get_inventory_data(), "love":$"..".love, "potions":$"../beaker".potions  }
	var file = FileAccess.open("user://savegame.json", FileAccess.WRITE)
	if file:
		file.store_string(JSON.stringify(save_data))
		file.close()
		print("Game Saved! ", save_data)
		
func _load_game():
	if not FileAccess.file_exists("user://savegame.json"):
		print("No save file found.")
		return
		
	var file = FileAccess.open("user://savegame.json", FileAccess.READ)
	if file:
		var json_string = file.get_as_text()
		file.close()
		
		var json = JSON.new()
		var error = json.parse(json_string)
		
		if error == OK:
			var data = json.get_data()
			var loaded_love: int = data["love"]
			var loaded_potions: int = data["potions"]
			$"..".love = loaded_love
			$"../beaker".potions = loaded_potions
			$"../beaker"._update_beaker_ui()
			$"../inventory"._load_inventory_data(data["inventory"])
			$"../inventory"._load_page()
			
			# Apply your data variables here (e.g., score = data["high_score"])
		else:
			print("Failed to parse JSON save file.")


func _on_timeout() -> void:
	_save_game()
