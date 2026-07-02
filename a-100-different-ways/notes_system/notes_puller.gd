extends Node
var potions:int = 0
var pulls:int = 0
var pull_rate_normal: Array[float] = [0.58,0.30,0.10,0.02]
var pull_rate_pity: Array[float] = [0,0.85,0.15,0]

@export var notes_normal: Array[Note]
@export var notes_rare: Array[Note]
@export var notes_superRare: Array[Note]
@export var notes_superSuperRare: Array[Note]

var notes_by_tier: Array = [notes_normal, notes_rare, notes_superRare, notes_superSuperRare]

@export var pulled_note: Note

func _ready() -> void:
	load_resources_from_folder("res://notes_system/notes_collection/")

func load_resources_from_folder(folder_path: String) -> void:
	var dir = DirAccess.open(folder_path)
	
	if dir:
		dir.list_dir_begin()
		var file_name = dir.get_next()
		
		while file_name != "":
			# Ignore folders and make sure it's a .tres file
			if not dir.current_is_dir() and file_name.ends_with(".tres"):
				var full_path = folder_path + file_name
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
			
			file_name = dir.get_next()
		dir.list_dir_end()
		
		print("Dynamically loaded ", notes_normal.size()+notes_rare.size()+notes_superRare.size()+notes_superSuperRare.size(), " resources.")
	else:
		print("Failed to open directory: ", folder_path)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _brew_potion()-> void:
	potions += 1
	$"../potions".text = str(potions)

func _on_beaker_button_pressed() -> void:
	if potions > 0:
		potions -= 1
		$"../potions".text = str(potions)
		pulled_note = _pull_note()
	
func _pull_note() -> Note:
	pulls += 1
	var tier: int = 0
	if pulls < 5:
		tier = _get_tier(pull_rate_normal)
	else:
		pulls = 0
		tier = _get_tier(pull_rate_pity)
	return notes_by_tier[tier].pick_random()

		
func _get_tier(probabilityArray: Array[float]) -> int:
	var randVal = randf()
	var cumulativeProb = 0
	for p in probabilityArray:
		cumulativeProb += p
		if randVal < cumulativeProb:
			print("got tier "+str(probabilityArray.find(p))+", with randVal="+str(randVal)+", cumulativeProb="+str(cumulativeProb)+" and p="+str(p))
			return probabilityArray.find(p)
	print("returning default tier")
	return 0
