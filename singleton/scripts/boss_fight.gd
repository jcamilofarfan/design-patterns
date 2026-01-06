extends Control
@onready var labelPhase: Label = $VBoxContainer/LabelPhase
@onready var labelDifficulty: Label = $VBoxContainer/LabelDifficulty

func _ready() -> void:
	labelPhase.text = str(BossFightDirector.instance.phase)

func _on_btn_next_phase_pressed() -> void:
	var newPhase = BossFightDirector.instance.next_phase()
	labelPhase.text = str(newPhase)

func _on_btn_back_to_main_pressed() -> void:
	get_tree().change_scene_to_file("res://singleton/scenes/main.tscn")

func _on_btn_toogle_difficulty_pressed() -> void:
	GameConfig.toggle_difficulty()
	print("[BossFight] difficulty -> ", GameConfig.get_value("difficulty"))
