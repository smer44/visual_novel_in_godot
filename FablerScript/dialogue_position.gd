# res://dialogue/dialogue_state.gd
extends Resource
class_name DialoguePosition

## File name of the JSON dialogue (example: "intro.json")
@export var file: String = ""


## Current label/anchor (empty = counting from start of array in the file)
@export var label: String = ""

## Number of steps after the current label.
@export var steps_after_label: int = 0

func _to_string():
	return "DialoguePosition (%s, %s, %d)" %[file,label,steps_after_label]
