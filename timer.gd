extends Control

var is_stopped = true
var hours = 0
var minutes = 0
var seconds = 0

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
