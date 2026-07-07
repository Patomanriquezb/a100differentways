extends Node
var potions:int = 0
var pulls:int = 0
var pull_rate_normal: Array[float] = [0.58,0.30,0.10,0.02]
var pull_rate_pity: Array[float] = [0,0.85,0.15,0]

@export var pulled_note: Note

func _ready() -> void:
	pass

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
		pulled_note.obtained = true
		$"../inventory"._load_page()
	
func _pull_note() -> Note:
	pulls += 1
	var tier: int = 0
	if pulls < 5:
		tier = _get_tier(pull_rate_normal)
	else:
		pulls = 0
		tier = _get_tier(pull_rate_pity)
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
