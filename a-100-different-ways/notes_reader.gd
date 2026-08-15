extends ColorRect

var current_note: Note
var label_original_size: Vector2
var parchment_original_size: Vector2
var parchment_margins_size: Vector2

var reading_queue: Array[Note]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	label_original_size = $parchment/Label.size
	parchment_original_size = $parchment.size
	parchment_margins_size = parchment_original_size - label_original_size
	
	$parchment/Label.custom_minimum_size = Vector2(label_original_size.x, 0.0)
	$parchment/Label.custom_maximum_size = Vector2(label_original_size.x, -1.0)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func add_note_to_queue(note: Note) -> void:
	reading_queue.append(note)

func _show_note(note: Note) -> void:
	reading_queue.append(note)
	_show_next_in_queue()

func _show_next_in_queue() -> void:
	if reading_queue.size() == 0:
		pass
	
	var note = reading_queue[0]
	reading_queue.remove_at(0)
	$parchment/Label.text = note.text
	
	var new_max_size = $parchment/Label.get_combined_minimum_size()
	new_max_size.x = $parchment/Label.custom_maximum_size.x
	
	$parchment/Label.custom_maximum_size = new_max_size
	
	$parchment.size	= new_max_size + parchment_margins_size

	$parchment.position = Vector2(960 - $parchment.size.x/2, 540 - $parchment.size.y/2)
	show()
	
func _close_note() -> void:
	if reading_queue.size() > 0:
		_show_next_in_queue()
	else:
		current_note = null
		$parchment/Label.text = ""
		hide()

func _on_button_pressed() -> void:
	_close_note()
