extends Resource
class_name Note

enum Rarity { None, Normal, Rare, SuperRare, SuperSuperRare }

@export var ID: int
@export var texture: Texture2D
@export var rarity: Rarity = Rarity.None
@export var title: String = ""
@export_multiline var text: String = ""

var obtained:bool = false

func _obtain() -> void:
	if !obtained:
		obtained = true
