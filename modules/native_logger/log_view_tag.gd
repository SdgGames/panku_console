extends Control

@export var tag_btn:Button
@export var rm_btn:Button

var tag_text:String
var tag_number:int = 0

## Counts the message if it contains this tag's text. The button text is set by refresh_text().
func check(message: String) -> void:
	if message.contains(tag_text):
		tag_number += 1

## Shows the current count on the tag button. Called when the log view rebuilds.
func refresh_text() -> void:
	tag_btn.text = "%s (%d)" % [tag_text, tag_number]
