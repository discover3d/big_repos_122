extends Control


func _ready() -> void:
	$"background/buttons-container/play-btn".connect("pressed", Callable(self, "_on_play_btn_pressed"))
	$"background/buttons-container/settings-btn".connect("pressed", Callable(self, "_on_settings_btn_pressed"))
	$"background/buttons-container/quit-btn".connect("pressed", Callable(self, "_on_quit_btn_pressed"))


func _on_play_btn_pressed():
	Loggie.msg("Play btn pressed").color("yellow").bold().info()
	get_tree().change_scene_to_file("res://scenes/dev-world/dev-world.tscn")


func _on_settings_btn_pressed():
	Loggie.msg("Settings btn pressed").color("yellow").bold().info()
	pass


func _on_quit_btn_pressed():
	Loggie.msg("Quit btn pressed").color("yellow").bold().info()
	get_tree().quit()
