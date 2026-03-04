extends Node

@onready var tickets = 100
@onready var current_location : Location
@export var location_array : Array[Location]

signal send_current_situation

func _on_ui_go_to_location(new_location) -> void:
	for l in location_array:
		if l.location_name == new_location:
			current_location = l
	emit_signal("send_current_situation", [current_location, tickets])
	
