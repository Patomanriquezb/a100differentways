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
			if currentNote.rarity == Note.Rarity.Normal:
				texture_normal = $"../..".unobtained_normal
			elif currentNote.rarity == Note.Rarity.Rare:
				texture_normal = $"../..".unobtained_rare
			elif currentNote.rarity == Note.Rarity.SuperRare:
				texture_normal = $"../..".unobtained_super_rare
			elif currentNote.rarity == Note.Rarity.SuperSuperRare:
				texture_normal = $"../..".unobtained_super_super_rare
		show()
	else:
		hide()


func _on_pressed() -> void:
	if currentNote != null:
		if currentNote.obtained:
			$"../../../readingCover"._show_note(currentNote)
