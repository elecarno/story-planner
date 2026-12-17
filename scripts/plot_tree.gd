extends Control

@onready var characters: Dictionary = story.characters
@onready var events: Dictionary = story.events

# ui nodes
@onready var char_headers: HBoxContainer = $vbox/char_headers
@onready var char_tracks:  HBoxContainer = $vbox/scroll/char_tracks

# scenes
@onready var char_header_scene: PackedScene = preload("res://scenes/char_header.tscn")
@onready var char_track_scene:  PackedScene = preload("res://scenes/char_track.tscn")

func _ready() -> void:
	update_plot_tree()

func update_plot_tree() -> void:
	for id in characters:
		var char_header: CharacterHeader = char_header_scene.instantiate()
		char_header.char_id = id
		char_headers.add_child(char_header)
		
		var char_track: CharacterTrack = char_track_scene.instantiate()
		char_track.char_id = id
		char_tracks.add_child(char_track)
	
