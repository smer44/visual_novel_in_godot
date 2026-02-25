# res://dialogue_script_executor.gd
extends Node
class_name Fabler

signal dialogue_stopped

@export var  exetutors : Array [AbstractFabler] =  []

@export var waitClickState : AbstractFablerState
@export var executeAndNextState : AbstractFablerState
@export var choiceState : AbstractFablerState

@export var starting_position : DialoguePosition

var current_state : AbstractFablerState


var knowledge: Dictionary = {}
var current_script_file = null

var dialogue_folder: String = "res://Dialogues"

var current_entry : Dictionary = {}



func _ready() -> void:
	current_state = executeAndNextState
	var first_entry = jump_state(starting_position)
	on_enter_entry(first_entry)
	
func _input(event: InputEvent) -> void:
	if current_state:
		current_state.input_owner(event,self)
		
func _process(delta: float) -> void:
	#print("Fabler._process : current_state : %s" % current_state )
	if current_state:
		current_state.process_owner(delta, self)
	
	
func change_state(new_state : AbstractFablerState) -> void:
	if current_state:
		current_state.on_exit(self)
	current_state = new_state
	current_state.on_enter(self)

func _get_dialogue_path(dialogue_file_name : String) -> String:
	# Builds the full path to the JSON file
	if dialogue_folder.is_empty():
		return dialogue_file_name
	return dialogue_folder.path_join(dialogue_file_name)

func jump_state(state: DialoguePosition)->Dictionary:
	print("Fabler.jump_state %s" % state)
	load_file(state.file)
	var entry = _get_label_in_current_knowledge(state.label)
	for i in range(state.steps_after_label):
		entry = entry["next"]
	return entry
	
func load_file(file:String)->void:
	if file != current_script_file:
		current_script_file = file
		knowledge = DialogueStriptLoaderJSON.loadf(_get_dialogue_path(current_script_file))
		

func _get_label_in_current_knowledge(label: String) -> Dictionary:
	var entry : Dictionary 
	if(label):
		entry = knowledge["labels"][label]
	else:
		entry = knowledge["entries"][0]

	return entry
	

func jump_goto_entry(entry: Dictionary) -> Dictionary:
	if entry.has("file"):
		load_file(entry["file"])
	var label :String= entry["goto"]
	return _get_label_in_current_knowledge(label)
		

func _change_state_for_entry(entry) -> void:
	if YDict.has_any(entry, ["speaker" ,"emote", "text"]):
		change_state(waitClickState)
	elif  entry.has("choices"):
		change_state(choiceState)
	else:
		if current_state != executeAndNextState:
			change_state(executeAndNextState)
		
func _emit_signal_for_entry(entry: Dictionary) -> void:
	if entry.is_empty():
		dialogue_stopped.emit()
	


func on_enter_entry(entry: Dictionary) -> void:	
	print("Fabler.on_enter_entry %s" % PP.without_key(entry,"next"))
	current_entry = entry
	_change_state_for_entry(entry)
	_emit_signal_for_entry(entry)
	# then other executors do job:
	for ex in exetutors:
		ex.on_enter(entry)
		
func advance_to_next_entry() -> void:
	if current_entry.is_empty():
		#on_enter_entry(current_entry)
		return
	# Follow linked chain if present:
	var next_entry = current_entry.get("next", {})
	
	on_enter_entry(next_entry)


func _on_idle_interaction_started(dialogue_position: DialoguePosition) -> void:
	var entry = jump_state(dialogue_position)
	on_enter_entry(entry)
