class_name CharacterHeader
extends PanelContainer

var char_id: String = "-1"
var char_name: String = "Nameless"
var char_col: String = "#69708a"

func _ready() -> void:
	name = char_id
	
	get_char_data()
	update_header_ui()
	
func get_char_data():
	var character: Dictionary = story.characters[char_id]
	
	char_name = character["name"]
	char_col = character["col"]
	
func update_header_ui() -> void:
	$bg.color = Color(char_col)
	$vbox/lab_char_name.text = char_name
	
	
