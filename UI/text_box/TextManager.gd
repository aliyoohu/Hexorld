extends Node

@onready var text_box_scene = preload("res://UI/text_box/text.tscn")

var dialog_lines: Array[String] = []
var current_line_index = 0

var sfx : AudioStream

var text_box
var text_box_position: Vector2

var is_dialog_active = false
var can_advance_line = false

var dialog_count : int = 0

var is_boss_slained : bool = false

func start_dialog(position: Vector2, lines: Array[String], speech_sfx : AudioStream):
	dialog_count = 0
	if is_dialog_active:
		return
	
	dialog_lines = lines
	text_box_position = position
	sfx = speech_sfx
	_show_text_box()
	is_dialog_active = true
	
func _show_text_box():
	text_box = text_box_scene.instantiate()
	text_box.finished_displaying.connect(_on_text_box_finished_playing)
	get_tree().root.add_child(text_box)
	text_box.global_position = text_box_position
	text_box.display_text(dialog_lines[current_line_index], sfx)
	can_advance_line = false
	
func _on_text_box_finished_playing():
	can_advance_line = true
	
func _unhandled_input(event):
	if (
		event.is_action_pressed("advance_dialog") &&
		is_dialog_active &&
		can_advance_line		
	):
		text_box.queue_free()
		current_line_index += 1
		if current_line_index >= dialog_lines.size():
			
			is_dialog_active = false
			current_line_index = 0
			dialog_count += 1
			return
		_show_text_box()

func get_dialog_count():
	return dialog_count
