extends TextureRect

@export var current_location : Location
@export var options_positions : Array[Vector2]
@onready var options_array = current_location.options_array
func _ready():
	create_option_buttons()

func create_option_buttons():
	for o in options_array.size():
		var new_option_button = Button.new()
		new_option_button.text = options_array[o].option_name
		if options_array.size() == options_positions.size():
			new_option_button.position = options_positions[o]
		add_child(new_option_button)
		print(new_option_button.text)
