@tool
@icon("node_dialog_text_icon.svg")
class_name DialogicNode_DialogText_Custom
extends DialogicNode_DialogText

@export var max_font_size: int = 24
@export var min_font_size: int = 12

func _fit_text_to_box() -> void:
	var current_size := max_font_size
	_apply_font_size(current_size)

	await get_tree().process_frame

	while get_content_height() > size.y and current_size > min_font_size:
		current_size -= 1
		_apply_font_size(current_size)
		await get_tree().process_frame

func _apply_font_size(font_size: int) -> void:
	add_theme_font_size_override("normal_font_size", font_size)
	add_theme_font_size_override("bold_font_size", font_size)
	add_theme_font_size_override("italics_font_size", font_size)
	add_theme_font_size_override("bold_italics_font_size", font_size)

## This is called by the [subsytem Text] to set text and play the reveal animation according to [member active_speed].
func reveal_text(_text: String, keep_previous:=false) -> void:
	if not enabled:
		return

	show()
	custom_fx_reset()

	if not keep_previous:
		text = _text
		base_visible_characters = 0

		if alignment == Alignment.CENTER:
			text = '[center]'+text
		elif alignment == Alignment.RIGHT:
			text = '[right]'+text
		visible_characters = 0

	else:
		base_visible_characters = len(text)
		visible_characters = len(get_parsed_text())
		custom_fx_update()
		text = text + _text

		# If Auto-Skip is enabled and we append the text (keep_previous),
		# we can skip revealing the text and just show it all at once.
		if DialogicUtil.autoload().Inputs.auto_skip.enabled:
			visible_characters = 1
			return
	
	_fit_text_to_box()
	revealing = true
	speed_counter = 0
	started_revealing_text.emit()
