extends Control

func _ready() -> void:
	# Demo: mostrar config actual
	print("[Main] difficulty = ", GameConfig.get_value("difficulty"))
	
func load_save_service() -> void:
	# Montamos el "autoload manual" en root
	var save_service = SaveService.new()
	save_service.name = "SaveService"
	get_tree().root.add_child(save_service)

func _on_btn_autoload_click_pressed() -> void:
	AudioService.play_ui_click()

func _on_btn_next_boss_phase_pressed() -> void:
	if BossFightDirector.instance:
		BossFightDirector.instance.next_phase()
	else:
		print("[Main] No BossFightDirector (not in boss scene)")

func _on_btn_save_root_service_pressed() -> void:
	if SaveService.instance:
		SaveService.instance.save_game()
	else:
		print("[Main] No SaveService (load Singleton)")

func _on_btn_reset_config_pressed() -> void:
	GameConfig.reset_to_defaults()
	print("[Main] config reset")

func _on_btn_show_current_config() -> void:
	GameConfig.show_current_info()

func _on_btn_go_boss_fight_pressed() -> void:
	get_tree().change_scene_to_file("res://singleton/scenes/boss_fight.tscn")
