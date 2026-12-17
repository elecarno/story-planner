class_name Event
extends VBoxContainer

var event_id: String = "-1"
var event_pos: int = -1

var host_id: String = "-1"
var guest_ids: Array = []
var content: String = "test"

var spacer_size: int = 50

var col: String = "#69708a"

@onready var node_scene: PackedScene = preload("res://scenes/event_char_node.tscn")

func _ready() -> void:
	name = event_id + ", " + str(event_pos)
	
	set_size(Vector2(size.x, size.y+200))
	
	get_event_data()
	update_spacing_ui()
	update_nodes_ui()
	update_event_ui()
	
func get_event_data() -> void:
	var event: Dictionary = story.events[event_id]
	
	host_id = event["host"]
	guest_ids = event["guests"]
	content = event["content"]
	
	col = story.characters[host_id]["col"]

func update_event_ui() -> void:
	$panel/bg.color = Color(col)
	$panel/content.text = content
	
	$panel.reset_size()
	reset_size()

func update_nodes_ui() -> void:
	for node in $nodes.get_children():
		remove_child(node)
		node.queue_free()
	
	for char_id in story.characters:
		if char_id in guest_ids:
			var character: Dictionary = story.characters[char_id]
			var node: EventCharacterNode = node_scene.instantiate()
			node.color = Color(character["col"])
			node.name = char_id
			node.char_id = char_id
			$nodes.add_child(node)
	
func update_spacing_ui() -> void:
	$spacer.custom_minimum_size = Vector2(0, spacer_size)
	$spacer.reset_size()
	reset_size()
