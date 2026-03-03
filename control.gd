extends Control


@onready var audio = $AudioStreamPlayer
const NO_LOOP = preload("res://no_loop.wav")
const LOOP = preload("res://loop.wav")


func _on_button_1_pressed() -> void:
	audio.autoplay = false
	audio.stream = NO_LOOP
	audio.play()


func _on_button_2_pressed() -> void:
	$Button2/AnimationPlayer.play("new_animation")


func _on_button_3_pressed() -> void:
	audio.autoplay = false
	audio.stream = LOOP
	audio.play()


func _on_button_4_pressed() -> void:
	remove_child(audio)
	audio.autoplay = true
	audio.stream = NO_LOOP
	add_child(audio)


func _on_stop_pressed() -> void:
	audio.stop()
