extends Node3D

const OBSIDIAN := Color("#0b0d10")
const CARBON := Color("#1a1e24")
const FROST := Color("#e6edf6")
const LIME := Color("#b7ff2e")
const CYAN := Color("#5debff")
const LABELS := {
	"en_US": ["OPEN RECOVERY COMPUTER", "Close", "Recovery computer ready", "NEX Engine visual pilot"],
	"pt_BR": ["ABRIR COMPUTADOR DE RECUPERAÇÃO", "Fechar", "Computador de recuperação pronto", "Piloto visual no NEX Engine"],
}

const FLOW_TEXT := {
	"en_US": {
		"mail": "Mail", "files": "Files", "academy": "Academy",
		"mail_help": "Recovery shift: find the manifest in Files.",
		"academy_help": "Read the file names and choose the recovery manifest.",
		"files_help": "Select the synthetic file requested by the recovery shift.",
		"attempts": "Attempts: %d", "restart": "Restart exercise",
		"idle": "", "correct": "Recovery manifest accepted.",
		"incorrect": "That file does not match. Try again.",
		"already_complete": "Exercise already complete.",
		"invalid_selection": "This selection is not available.",
		"attempt_limit": "Attempt limit reached.",
		"load_failed": "Saved progress could not be loaded.",
		"save_failed": "Progress could not be saved. Try again."
	},
	"pt_BR": {
		"mail": "E-mail", "files": "Arquivos", "academy": "Academia",
		"mail_help": "Turno de recuperação: encontre o manifesto em Arquivos.",
		"academy_help": "Leia os nomes dos arquivos e escolha o manifesto de recuperação.",
		"files_help": "Selecione o arquivo sintético solicitado pelo turno de recuperação.",
		"attempts": "Tentativas: %d", "restart": "Reiniciar exercício",
		"idle": "", "correct": "Manifesto de recuperação aceito.",
		"incorrect": "O arquivo não corresponde. Tente de novo.",
		"already_complete": "Exercício já concluído.",
		"invalid_selection": "Esta seleção não está disponível.",
		"attempt_limit": "Limite de tentativas atingido.",
		"load_failed": "Não foi possível carregar o progresso salvo.",
		"save_failed": "Não foi possível salvar o progresso. Tente de novo."
	}
}

const FILE_IDS := {
	"briefing": "briefing.txt",
	"recovery_manifest": "recovery_manifest.txt",
	"shift_note": "shift_note.txt"
}

var language := "en_US"
var camera: Camera3D
var open_button: Button
var close_button: Button
var language_button: Button
var status_label: Label
var desktop_status: Label
var desktop: PanelContainer
var app_buttons: Dictionary = {}
var file_buttons: Dictionary = {}
var file_actions: VBoxContainer
var app_hint: Label
var progress_label: Label
var exercise_status: Label
var restart_button: Button
var active_app := ""
@onready var recovery: Node = $RecoveryFlow


func _ready() -> void:
	_build_apartment()
	_build_interface()
	_set_language(language)
	open_button.grab_focus()
	print("ZT_NEX_PILOT_READY")


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel") and desktop.visible:
		_set_desktop_open(false)
		get_viewport().set_input_as_handled()


func _build_apartment() -> void:
	_box("Floor", Vector3(0, -0.13, 0), Vector3(8, 0.25, 8), Color("#2b353e"))
	_box("Ceiling", Vector3(0, 3.07, 0), Vector3(8, 0.14, 8), Color("#313843"))
	_box("Back wall", Vector3(0, 1.5, -4), Vector3(8, 3, 0.17), Color("#555e69"))
	_box("Front wall", Vector3(0, 1.5, 4), Vector3(8, 3, 0.17), Color("#454b53"))
	_box("Side wall left", Vector3(-4, 1.5, 0), Vector3(0.17, 3, 8), Color("#434d57"))
	_box("Side wall right", Vector3(4, 1.5, 0), Vector3(0.17, 3, 8), Color("#485461"))
	for x in range(-3, 4):
		_box("Floor seam", Vector3(x, 0.005, 0), Vector3(0.012, 0.012, 7.8), Color("#182128"))
	_box("Desk", Vector3(0, 0.82, -1.3), Vector3(2.4, 0.12, 1), Color("#66554c"))
	for x in [-1.03, 1.03]:
		for z in [-1.65, -0.95]:
			_box("Desk leg", Vector3(x, 0.4, z), Vector3(0.12, 0.8, 0.12), CARBON)
	_box("Monitor stem", Vector3(0, 1.03, -1.6), Vector3(0.17, 0.35, 0.14), CARBON)
	_box("Monitor base", Vector3(0, 0.91, -1.56), Vector3(0.46, 0.05, 0.3), CARBON)
	_box("Recovery monitor", Vector3(0, 1.39, -1.62), Vector3(1.25, 0.74, 0.14), OBSIDIAN)
	_box("Monitor screen", Vector3(0, 1.4, -1.54), Vector3(1.15, 0.64, 0.026), Color("#174b58"), Color("#174b58"))
	_box("Monitor status strip", Vector3(0, 1.22, -1.523), Vector3(0.79, 0.011, 0.006), CYAN, CYAN)
	_box("Keyboard", Vector3(0, 0.91, -1.06), Vector3(0.8, 0.045, 0.25), OBSIDIAN)
	_box("Window pane", Vector3(2.45, 1.68, -3.895), Vector3(1.84, 1.22, 0.035), Color("#204a61"), Color("#133344"))
	for offset in [-0.92, 0.0, 0.92]:
		_box("Window mullion", Vector3(2.45 + offset, 1.68, -3.85), Vector3(0.065, 1.28, 0.075), CARBON)
	_box("Window sill", Vector3(2.45, 1.04, -3.8), Vector3(1.96, 0.065, 0.19), Color("#6b7277"))
	_box("Door", Vector3(-2.7, 1.04, -3.86), Vector3(0.98, 2.08, 0.09), Color("#303c48"))
	_box("Handle", Vector3(-2.39, 1.02, -3.79), Vector3(0.11, 0.04, 0.06), Color("#9c9182"))
	_box("Rug", Vector3(-2.46, 0.014, -0.46), Vector3(1.77, 0.018, 2.76), Color("#2e4551"))
	_box("Sofa base", Vector3(-2.72, 0.28, -1.57), Vector3(1.78, 0.52, 0.85), Color("#59636b"))
	_box("Sofa back", Vector3(-2.72, 0.68, -1.92), Vector3(1.78, 0.61, 0.18), Color("#515e69"))
	for x in [-3.19, -2.24]:
		_box("Sofa cushion", Vector3(x, 0.58, -1.5), Vector3(0.81, 0.16, 0.56), Color("#78838b"))
	_box("Side table", Vector3(2.47, 0.27, -1.89), Vector3(0.75, 0.54, 0.75), Color("#554c46"))
	_box("Lamp", Vector3(2.47, 0.74, -1.89), Vector3(0.29, 0.29, 0.29), Color("#d0a477"), Color("#c7803d"))
	_light(Vector3(2.47, 0.99, -1.89), Color("#ffb974"), 1.6, 6.0)
	_light(Vector3(2.7, 2.01, -3.5), Color("#82d1ff"), 1.15, 7.0)
	_light(Vector3(-1.5, 2.67, 0.45), Color("#e1ecff"), 1.35, 8.0)
	var world := WorldEnvironment.new()
	var settings := Environment.new()
	settings.background_mode = Environment.BG_COLOR
	settings.background_color = OBSIDIAN
	settings.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	settings.ambient_light_color = Color("#b7c6d8")
	settings.ambient_light_energy = 0.36
	settings.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	settings.ssao_enabled = true
	world.environment = settings
	add_child(world)
	camera = Camera3D.new()
	camera.position = Vector3(0, 1.61, 2.7)
	camera.fov = 62
	add_child(camera)
	camera.look_at(Vector3(0, 1.31, -1.35))
	camera.make_current()


func _box(label: String, center: Vector3, size: Vector3, color: Color, glow := Color.BLACK) -> void:
	var part := MeshInstance3D.new()
	part.name = label
	var box := BoxMesh.new()
	box.size = size
	part.mesh = box
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 0.75
	if glow != Color.BLACK:
		material.emission_enabled = true
		material.emission = glow
	part.material_override = material
	part.position = center
	add_child(part)


func _light(center: Vector3, color: Color, energy: float, distance: float) -> void:
	var lamp := OmniLight3D.new()
	lamp.position = center
	lamp.light_color = color
	lamp.light_energy = energy
	lamp.omni_range = distance
	lamp.shadow_enabled = true
	add_child(lamp)


func _build_interface() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	var frame := VBoxContainer.new()
	frame.position = Vector2(36, 36)
	frame.add_theme_constant_override("separation", 9)
	layer.add_child(frame)
	var title := Label.new()
	title.text = "ZERO TRACE"
	title.add_theme_font_size_override("font_size", 31)
	title.add_theme_color_override("font_color", FROST)
	frame.add_child(title)
	status_label = Label.new()
	status_label.add_theme_color_override("font_color", CYAN)
	frame.add_child(status_label)
	var actions := HBoxContainer.new()
	actions.add_theme_constant_override("separation", 10)
	frame.add_child(actions)
	open_button = Button.new()
	open_button.add_theme_color_override("font_color", LIME)
	open_button.pressed.connect(_set_desktop_open.bind(true))
	actions.add_child(open_button)
	language_button = Button.new()
	language_button.pressed.connect(_cycle_language)
	actions.add_child(language_button)
	desktop = PanelContainer.new()
	var panel_style := StyleBoxFlat.new()
	panel_style.bg_color = CARBON
	panel_style.border_color = LIME
	panel_style.border_width_left = 3
	panel_style.content_margin_left = 24
	panel_style.content_margin_right = 24
	panel_style.content_margin_top = 16
	panel_style.content_margin_bottom = 16
	desktop.add_theme_stylebox_override("panel", panel_style)
	layer.add_child(desktop)
	desktop.set_anchors_and_offsets_preset(Control.PRESET_CENTER, Control.PRESET_MODE_KEEP_SIZE)
	desktop.offset_left = -245
	desktop.offset_right = 245
	desktop.offset_top = -175
	desktop.offset_bottom = 175
	var interior := VBoxContainer.new()
	interior.add_theme_constant_override("separation", 12)
	desktop.add_child(interior)
	var os_title := Label.new()
	os_title.text = "NULL OS"
	os_title.add_theme_font_size_override("font_size", 26)
	interior.add_child(os_title)
	desktop_status = Label.new()
	interior.add_child(desktop_status)
	var apps := HBoxContainer.new()
	interior.add_child(apps)
	for app in ["mail", "files", "academy"]:
		var button := Button.new()
		button.pressed.connect(_open_app.bind(app))
		app_buttons[app] = button
		apps.add_child(button)
	app_hint = Label.new()
	app_hint.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	interior.add_child(app_hint)
	file_actions = VBoxContainer.new()
	interior.add_child(file_actions)
	for file_id in FILE_IDS:
		var file_button := Button.new()
		file_button.text = FILE_IDS[file_id]
		file_button.pressed.connect(_submit_file.bind(file_id))
		file_buttons[file_id] = file_button
		file_actions.add_child(file_button)
	restart_button = Button.new()
	restart_button.pressed.connect(_restart_exercise)
	file_actions.add_child(restart_button)
	progress_label = Label.new()
	interior.add_child(progress_label)
	exercise_status = Label.new()
	exercise_status.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	interior.add_child(exercise_status)
	close_button = Button.new()
	close_button.pressed.connect(_set_desktop_open.bind(false))
	interior.add_child(close_button)
	desktop.hide()


func _cycle_language() -> void:
	_set_language("pt_BR" if language == "en_US" else "en_US")


func _set_language(locale: String) -> void:
	language = locale
	var strings: Array = LABELS[locale]
	open_button.text = strings[0]
	close_button.text = strings[1]
	desktop_status.text = strings[2]
	status_label.text = strings[3]
	language_button.text = "EN / PT-BR · " + ("EN" if locale == "en_US" else "PT-BR")
	_refresh_flow()


func _set_desktop_open(value: bool) -> void:
	if value and not recovery.call("Boot"):
		_refresh_flow()
		return
	if not value:
		recovery.call("PowerOff")
	desktop.visible = value
	open_button.disabled = value
	language_button.disabled = value
	active_app = ""
	_refresh_flow()
	if value:
		close_button.grab_focus()
	else:
		open_button.grab_focus()


func _open_app(app: String) -> void:
	if recovery.call("OpenApp", app):
		active_app = app
		_refresh_flow()


func _submit_file(file_id: String) -> void:
	recovery.call("Submit", file_id)
	_refresh_flow()


func _restart_exercise() -> void:
	recovery.call("Restart")
	_refresh_flow()


func _refresh_flow() -> void:
	var strings: Dictionary = FLOW_TEXT[language]
	var status: String = recovery.call("ReadStatus")
	for app in app_buttons:
		app_buttons[app].text = strings[app]
	app_hint.text = "" if active_app.is_empty() else strings[active_app + "_help"]
	file_actions.visible = active_app == "files"
	restart_button.text = strings["restart"]
	progress_label.text = strings["attempts"] % recovery.call("ReadAttempts")
	if status == "load_failed":
		status_label.text = strings[status]
	exercise_status.text = strings["already_complete"] if status == "idle" and recovery.call("IsComplete") else strings[status]
