@tool
extends EditorPlugin
var menu
func _enter_tree():
	menu = MenuButton.new()
	menu.text = "Боссы"
	for n in ["Кампания","Владимир","Тимур","Денис","Лёва","Иван","Виталий","Серёга","Димарик","Папа Димарика"]:
		menu.get_popup().add_item(n)
	menu.get_popup().index_pressed.connect(select)
	add_control_to_container(CONTAINER_TOOLBAR,menu)
func select(i):
	var file = FileAccess.open("user://practice.txt",FileAccess.WRITE)
	file.store_string(str(i))
	file.close()
	EditorInterface.stop_playing_scene()
	EditorInterface.play_main_scene()
func _exit_tree():
	remove_control_from_container(CONTAINER_TOOLBAR,menu)
	menu.queue_free()

