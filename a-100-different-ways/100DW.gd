extends Control
var love = 0
var potions = 0
var loveToPotionRate = 20

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$loveCounter.text = str(love)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_monster_pressed() -> void:
	love+=1
	if love == loveToPotionRate:
		$beaker._brew_potion()
		love = 0
	$loveCounter.text = str(love)


func _on_slot_1_pressed() -> void:
	pass # Replace with function body.
