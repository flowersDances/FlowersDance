extends Area2D
class_name Point

var grid_pos:Vector2i
signal click_point_signal(Vector2i)

func _ready() -> void:
	position.x+=BoardCommon.offset.x
	position.y=BoardCommon.offset.y


func on_click(): click_point_signal.emit(self)
