extends TextureButton
class_name InventorySlot

@export var currentNote: Note


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _update_button() -> void:
	if currentNote != null:
		if currentNote.obtained:
			texture_normal = currentNote.texture
		else:
			texture_normal = $"../..".unobtained_normal
		show()
	else:
		hide()


func _on_pressed() -> void:
	pass # Replace with function body.
