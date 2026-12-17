class_name CharacterTrack
extends VBoxContainer

@onready var event_scene: PackedScene = preload("res://scenes/event.tscn")

var char_id: String = "-1"
var char_name: String = "Nameless"
var char_col: String = "#69708a"

func _ready() -> void:
	name = char_id
	
	get_char_data()
	refresh_events_ui()
	
func get_char_data():
	var character: Dictionary = story.characters[char_id]
	char_col = character["col"]
	
func refresh_events_ui() -> void:
	for event in get_children():
		remove_child(event)
		event.queue_free()
		
	var char_event_ids: Array = []
	for id in story.events:
		var event: Dictionary = story.events[id]
		if event["host"] == char_id:
			char_event_ids.append(id)
	
	char_event_ids.sort_custom(func(a: String, b: String) -> bool:
		return story.events[a]["position"] < story.events[b]["position"]
	)
	
	for id in char_event_ids:
		add_event_ui(id)
	
	
func add_event_ui(event_id: String) -> void:
	var event: Event = event_scene.instantiate()
	event.event_id = event_id
	event.event_pos = story.events[event_id]["position"]
	add_child(event)
	
	
