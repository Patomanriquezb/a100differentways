extends Node
class_name Inventory

@export var notes_normal: Array[Note]
@export var notes_rare: Array[Note]
@export var notes_superRare: Array[Note]
@export var notes_superSuperRare: Array[Note]

var notes_by_tier: Array = [notes_normal, notes_rare, notes_superRare, notes_superSuperRare]
var all_notes_linear: Array[Note]

@export var slots: Array[InventorySlot]

@export var current_page: int = 0
@export var last_page: int = 0

@export var unobtained_normal: Texture2D
@export var unobtained_rare: Texture2D
@export var unobtained_super_rare: Texture2D
@export var unobtained_super_super_rare: Texture2D

func _ready() -> void:
	_load_resources_from_folder("res://notes_system/notes_collection/")
	_linearize_notes()
	last_page = ceil(all_notes_linear.size()/slots.size())
	_load_page()

func _load_resources_from_folder(folder_path: String) -> void:
	var resources = ResourceLoader.list_directory(folder_path)
	if resources.size() > 0:	
		for resource in resources:
			if resource.ends_with(".tres"): 
				var full_path = folder_path + resource
				var res: Note = load(full_path)
					
				if res:
					if res.rarity == Note.Rarity.Normal:
						notes_normal.append(res)
					elif res.rarity == Note.Rarity.Rare:
						notes_rare.append(res)
					elif res.rarity == Note.Rarity.SuperRare:
						notes_superRare.append(res)
					elif res.rarity == Note.Rarity.SuperSuperRare:
						notes_superSuperRare.append(res)
					else:
						pass
			#print("Dynamically loaded ", notes_normal.size()+notes_rare.size()+notes_superRare.size()+notes_superSuperRare.size(), " resources.")
	else:
		print("Failed to open directory: ", folder_path)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _linearize_notes() -> void:
	for nA in notes_by_tier:
		for n in nA:
			all_notes_linear.append(n)
	
func _load_page() -> void:
	for i in slots.size():
		if i + current_page*slots.size() < all_notes_linear.size():
			slots[i].currentNote = all_notes_linear[i + current_page*slots.size()]
		else:
			slots[i].currentNote = null
		slots[i]._update_button()
	if current_page == 0:
		$left.hide()
	elif current_page == last_page:
		$right.hide()
	else:
		if !$left.visible:
			$left.show()
		if !$right.visible:
			$right.show()
	$"../currentPage".text = str(current_page+1)
		
func _next_page() -> void:
	if current_page < last_page:
		current_page += 1
	_load_page()
	
func _prev_page() -> void:
	if current_page > 0:
		current_page -= 1
	_load_page()

func _on_left_pressed() -> void:
	_prev_page()

func _on_right_pressed() -> void:
	_next_page()
	
func _get_inventory_data() -> Array:
	var save_data: Array = []
	for i in all_notes_linear.size():
		save_data.append({"id": all_notes_linear[i].ID, "state": all_notes_linear[i].obtained, "index": i})
	return save_data
	
func _load_inventory_data(json_data) -> void:
	##print("Loaded Data: ", json_data)
	for i in json_data.size():
		if json_data[i]["state"] == true:
			var loaded_index: int = json_data[i]["index"]
			if all_notes_linear[loaded_index].ID == json_data[i]["id"]:
				all_notes_linear[loaded_index].obtained = json_data[i]["state"]
			else:
				var correct_note = _find_note_by_id(json_data[i]["id"])
				if correct_note != null:
					correct_note.obtained = json_data[i]["state"]
		
func _find_note_by_id(id: int) -> Note:
	for i in all_notes_linear.size():
		if all_notes_linear[i].ID == id:
			return all_notes_linear[i]
	return null
