extends RefCounted
class_name DialogueStriptLoaderJSON

## Loads a dialogue JSON file and returns:
## {
##   "entries": Array,                    # full parsed array
##   "labels": Dictionary,                # label_name -> label object (Dictionary)
##   "label_indices": Dictionary,         # label_name -> index in entries
##   "path": String
## }
##
## Returns {} on failure.

static func loadf(file_path: String) -> Dictionary:
	var result: Dictionary = {
	"entries": [],
	"labels": {},
	}
	
	# 1) Read file
	var f := FileAccess.open(file_path, FileAccess.READ)
	if f == null:
		push_error("Dialogue loader: cannot open file: %s" % file_path)
		return {}
	
	var json_text := f.get_as_text()
	f.close()
	# 2) Parse JSON
	
	var json := JSON.new()
	var err := json.parse(json_text)
	if err != OK:
		push_error(
			"Dialogue loader: JSON parse error in %s at line %d: %s"
			% [file_path, json.get_error_line(), json.get_error_message()]
		)
		return {}
		
	var data = json.data
	if not (data is Array):
		push_error("Dialogue loader: root JSON must be an Array in file: %s" % file_path)
		return {}	
	
	var entries: Array = data
	var labels: Dictionary = {}
	#var label_indices: Dictionary = {}
	
	var last_entry = null
	# 3) Index labels
	for i in range(entries.size()):
		var entry = entries[i]
		if not (entry is Dictionary):
			push_warning("Dialogue loader: entry at index %d is not an object (Dictionary)." % i)
			continue
		var edict :Dictionary = entry 
		_add_if_label(edict,i,labels)
		if last_entry != null:
			last_entry["next"] = entry
		
		if entry.has("choices") or entry.has("goto") or entry.has("change")  :
			last_entry = null 
		else:
			last_entry = entry
		
			
	result["entries"] = entries
	result["labels"] = labels
	return result
	
static func _add_if_label(entry: Dictionary, i : int,  labels : Dictionary):
	if not entry.has("anchor"):
		return 
		
	var label_name := str(entry.get("anchor", "")).strip_edges()
	if label_name.is_empty():
		push_warning("Dialogue loader: empty anchor at index %d" % i)
		return
		
	if labels.has(label_name):
		push_warning(
			"Dialogue loader: duplicate anchor '%s' at index %d. Ignoring duplicate."
			% [label_name, i]
		)
		return 
	labels[label_name] = entry          # label_name -> label object
