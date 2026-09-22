extends Node
var potions:int = 0
var pulls:int = 0
var pulls_for_pity:int = 0
var pulls_without_sr_ssr:int = 0
var pulls_without_ssr:int = 0
var pulls_soft_pity: int = 0

var pull_rate_normal: Array[float] = [0.58,0.30,0.10,0.02]
var pull_rate_pity: Array[float] = [0,0.85,0.15,0]
var pull_rate_sr_ssr: Array[float] = [0,0,0.95,0.05]

var pull_button_scale_factor: float = 1.3


func _ready() -> void:
	_update_beaker_ui()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _brew_potion()-> void:
	potions += 1
	_update_beaker_ui()

	
func _pull_note() -> Note:
	pulls += 1
	pulls_for_pity += 1
	pulls_without_sr_ssr += 1
	pulls_without_ssr += 1
	
	var tier: int = 0
	
	##soft pity
	if pulls > 30:
		pulls_soft_pity += 1
		
	if pulls_soft_pity == 5:
		pull_rate_pity = [0,0.80,0.15,0.05]
	elif pulls_soft_pity == 10:
		pull_rate_pity = [0,0.75,0.15,0.10]
	elif pulls_soft_pity == 15:
		pull_rate_pity = [0,0.70,0.15,0.15]
	elif pulls_soft_pity == 20:
		pull_rate_pity = [0,0,0,1]
	
	##hard pity
	if pulls_without_ssr >= 50:
		tier = 4
	elif pulls_without_sr_ssr >= 10:
		tier = _get_tier(pull_rate_sr_ssr)
	elif pulls_for_pity >= 5:
		tier = _get_tier(pull_rate_pity)
		pulls_for_pity = 0
	else:
		tier = _get_tier(pull_rate_normal)
		
	if tier == 2:
		pulls_without_sr_ssr = 0
	elif tier == 3:
		pulls_without_sr_ssr = 0
		pulls_without_ssr = 0
		pulls_soft_pity = 0
		
	return $"../inventory".notes_by_tier[tier].pick_random()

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


func _on_pull_1_pressed() -> void:
	if potions > 0:
		potions -= 1
		_update_beaker_ui()
		var pulled_note = _pull_note()
		pulled_note.obtained = true
		$"../GameMemory"._save_game()
		$"../inventory"._load_page()
		$"../readingCover"._show_note(pulled_note)


func _on_pull_5_pressed() -> void:
	if potions > 4:
		potions -= 5
		_update_beaker_ui()
		for i in 5:
			var pulled_note = _pull_note()
			$"../readingCover".add_note_to_queue(pulled_note)
			pulled_note.obtained = true
		$"../GameMemory"._save_game()
		$"../inventory"._load_page()
		$"../readingCover"._show_next_in_queue()
		
func _update_beaker_ui() -> void:
	$"../potions".text = str(potions)
	if potions == 0:
		$pull_1.disabled = true
	else:
		$pull_1.disabled = false
	
	if potions < 5:
		$pull_5.disabled = true
	else:
		$pull_5.disabled = false


func _on_pull_1_mouse_entered() -> void:
	if $pull_1.disabled == false:
		$pull_1.scale = Vector2(pull_button_scale_factor, pull_button_scale_factor)


func _on_pull_1_mouse_exited() -> void:
	$pull_1.scale = Vector2(1.0,1.0)


func _on_pull_5_mouse_entered() -> void:
	if $pull_5.disabled == false:
		$pull_5.scale = Vector2(pull_button_scale_factor, pull_button_scale_factor)


func _on_pull_5_mouse_exited() -> void:
	$pull_5.scale = Vector2(1.0,1.0)
