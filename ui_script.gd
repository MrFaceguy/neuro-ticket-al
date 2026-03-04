extends Control

signal go_to_location


func _on_bedroom_button_button_up() -> void:
	emit_signal("go_to_location", "Bedroom")
