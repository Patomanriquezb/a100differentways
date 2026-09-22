extends Control
var love = 0
##var potions = 0
var loveToPotionRate = 20

# Load the custom images for the mouse cursor.
var cursor_normal = load("res://sprites/100DWCursorNormal.PNG")
var cursor_petting = load("res://sprites/100DWCursorPetting.PNG")

const PARTICLE_SCENE = preload("res://gpu_particles_2d.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$GameMemory._load_game()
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
	if !$Monster/AnimationPlayer.is_playing():
		_animate_monster()
	_emmit_hearts()


func _on_monster_mouse_entered() -> void:
	Input.set_custom_mouse_cursor(cursor_petting)


func _on_monster_mouse_exited() -> void:
	Input.set_custom_mouse_cursor(cursor_normal)
	
func _animate_monster() -> void:
	$Monster/AnimationPlayer.play("happy_monster")
	
func _emmit_hearts() -> void:
	var new_particles = PARTICLE_SCENE.instantiate()
	new_particles.global_position = $Monster/GPUParticles2D.global_position
	add_child(new_particles)
	
	# Start emission
	new_particles.emitting = true
	
	# Automatically clean up the node from memory once done
	new_particles.finished.connect(func(): new_particles.queue_free())
	
