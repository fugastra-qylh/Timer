extends Control

var is_stopped = true
var hours = 0
var minutes = 0
var seconds = 0

func _ready() -> void:
	await RenderingServer.frame_post_draw
	DisplayServer.window_set_title("Timery", get_window().get_window_id())

func _on_start_pressed() -> void:
	if $Timer.paused:
		_on_pause_pressed()
	if is_stopped:
		is_stopped = false
		$Timer.start()
		$CenterContainer/VBoxContainer/Start.text = "Stop"
	else:
		is_stopped = true
		$Timer.stop()
		hours = 0
		minutes = 0
		seconds = 0
		$CenterContainer/VBoxContainer/Start.text = "Start"


func _on_pause_pressed() -> void:
	if $Timer.paused:
		$Timer.paused = false
		$CenterContainer/VBoxContainer/Pause.text = "Pause"
	else:
		$Timer.paused = true
		$CenterContainer/VBoxContainer/Pause.text = "Resume"


func _on_timer_timeout() -> void:
	seconds += 1
	if seconds < 10:
		$CenterContainer/VBoxContainer/HBoxContainer/Seconds.text = "0" + str(seconds)
	elif seconds >9 and seconds < 60:
		$CenterContainer/VBoxContainer/HBoxContainer/Seconds.text = str(seconds)
	else:
		minutes += 1
		if minutes < 10:
			$CenterContainer/VBoxContainer/HBoxContainer/Minutes.text = "0" + str(minutes)
		elif minutes >9 and minutes < 60:
			$CenterContainer/VBoxContainer/HBoxContainer/Minutes.text = str(minutes)
		else:
			$CenterContainer/VBoxContainer/HBoxContainer/Hours.show()
			$CenterContainer/VBoxContainer/HBoxContainer/Label2.show()
			hours += 1
			if hours < 10:
				$CenterContainer/VBoxContainer/HBoxContainer/Hours.text = "0" + str(hours)
			elif hours > 9 and hours < 60:
				$CenterContainer/VBoxContainer/HBoxContainer/Hours.text = str(hours)
			else:
				hours = 0
				$CenterContainer/VBoxContainer/HBoxContainer/Hours.text = "0" + str(hours)
			minutes = 0
			$CenterContainer/VBoxContainer/HBoxContainer/Minutes.text = "0" + str(minutes)
		seconds = 0
		$CenterContainer/VBoxContainer/HBoxContainer/Seconds.text = "0"+ str(seconds)


func screenshot(image_name: String = "screenshot") -> void:
	var img = get_viewport().get_texture().get_image()
	var base = "user://"
	var export_path = base + image_name + ".png"
	
	if FileAccess.file_exists(export_path):
		var file_index = 1
		while FileAccess.file_exists(base + image_name + str(file_index) + ".png"):
			file_index += 1
		export_path = base + image_name + str(file_index) + ".png"
	
	img.save_png(export_path)
	OS.get_system_dir(OS.SYSTEM_DIR_DOWNLOADS)

func _on_share_pressed() -> void:
	$"CenterContainer/VBoxContainer/I focused for".show()
	$CenterContainer/VBoxContainer/HBoxContainer/Hours.show()
	$CenterContainer/VBoxContainer/HBoxContainer/Label2.show()
	$CenterContainer/VBoxContainer/Start.hide()
	$CenterContainer/VBoxContainer/Pause.hide()
	$CenterContainer/VBoxContainer/Share.hide()
	await get_tree().create_timer(0.5).timeout
	screenshot()
	$"CenterContainer/VBoxContainer/I focused for".hide()
	$CenterContainer/VBoxContainer/Start.show()
	$CenterContainer/VBoxContainer/Pause.show()
	$CenterContainer/VBoxContainer/Share.show()
