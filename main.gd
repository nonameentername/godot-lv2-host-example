extends Node2D

var amsynth: AudioPluginHostInstance


func _ready():
	AudioPluginHostServer.plugin_ready.connect(_on_plugin_ready)


func _update_volume(value):
	amsynth.set_input_parameter(14, value)


func _update_lfo_freq(value):
	amsynth.set_input_parameter(15, value)


func _update_freq_mod_amount(value):
	amsynth.set_input_parameter(19, value)


func _on_plugin_ready(_name):
	amsynth = AudioPluginHostServer.get_instance(_name)
	if amsynth == null:
		return

	_update_volume(1)
	_update_freq_mod_amount(1)

	amsynth.note_on(0, 0, 64, 64)

	var tween = get_tree().create_tween()
	tween.parallel().tween_method(_update_volume, 1.0, 0.0, 4.0)
	tween.parallel().tween_method(_update_lfo_freq, 0.0, 7.0, 4.0)

	await get_tree().create_timer(4.0).timeout

	amsynth.note_off(0, 0, 64)

	await get_tree().create_timer(1.0).timeout
	_update_volume(1)
	_update_lfo_freq(0)

	amsynth.note_on(0, 0, 60, 64)

	await get_tree().create_timer(0.2).timeout

	amsynth.note_on(0, 0, 64, 64)

	await get_tree().create_timer(0.2).timeout

	amsynth.note_on(0, 0, 67, 64)

	await get_tree().create_timer(2.0).timeout

	amsynth.note_off(0, 0, 60)
	amsynth.note_off(0, 0, 64)
	amsynth.note_off(0, 0, 67)
