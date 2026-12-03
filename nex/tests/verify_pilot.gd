extends SceneTree


func _initialize() -> void:
	call_deferred("_verify")


func _verify() -> void:
	var pilot = load("res://pilot/apartment.tscn").instantiate()
	pilot.get_node("RecoveryFlow").SessionOnly = true
	root.add_child(pilot)
	await process_frame
	var problems: Array[String] = []
	if not pilot.camera.current or pilot.get_child_count() < 25:
		problems.append("Apartment camera or geometry missing")
	if not pilot.open_button.has_focus() or pilot.desktop.visible:
		problems.append("Initial focus or desktop state incorrect")
	pilot.language_button.pressed.emit()
	if pilot.language != "pt_BR" or pilot.open_button.text != "ABRIR COMPUTADOR DE RECUPERAÇÃO":
		problems.append("Portuguese UI failed")
	pilot.open_button.pressed.emit()
	if not pilot.desktop.visible or not pilot.close_button.has_focus() or not pilot.open_button.disabled:
		problems.append("Open/focus transition failed")
	if pilot.desktop_status.text != "Computador de recuperação pronto":
		problems.append("Desktop locale failed")
	pilot.app_buttons["mail"].pressed.emit()
	if not pilot.app_hint.text.begins_with("Turno"):
		problems.append("Mail clue failed")
	pilot.app_buttons["academy"].pressed.emit()
	if not pilot.app_hint.text.begins_with("Leia"):
		problems.append("Academy clue failed")
	pilot.app_buttons["files"].pressed.emit()
	pilot.file_buttons["briefing"].pressed.emit()
	if pilot.recovery.call("ReadAttempts") != 1 or pilot.recovery.call("ReadStatus") != "incorrect":
		problems.append("Incorrect submission did not record an attempt")
	pilot.file_buttons["recovery_manifest"].pressed.emit()
	if not pilot.recovery.call("IsComplete") or pilot.exercise_status.text != "Manifesto de recuperação aceito.":
		problems.append("Correct submission did not complete the exercise")
	pilot.file_buttons["recovery_manifest"].pressed.emit()
	if pilot.recovery.call("ReadAttempts") != 2:
		problems.append("Completed exercise recorded a duplicate attempt")
	pilot.restart_button.pressed.emit()
	if pilot.recovery.call("IsComplete") or pilot.recovery.call("ReadAttempts") != 0:
		problems.append("Restart did not reset the exercise")
	pilot.close_button.pressed.emit()
	if pilot.desktop.visible or not pilot.open_button.has_focus() or pilot.open_button.disabled:
		problems.append("Close/focus return failed")
	pilot.language_button.pressed.emit()
	if pilot.language != "en_US" or pilot.desktop_status.text != "Recovery computer ready":
		problems.append("English round trip failed")
	if not problems.is_empty():
		for problem in problems:
			push_error(problem)
		quit(1)
		return
	print("ZT_NEX_PILOT_SMOKE_OK geometry camera focus desktop en_US pt_BR CSharp exercise")
	quit(0)
