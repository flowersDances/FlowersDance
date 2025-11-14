extends Node2D

class_name Point ## 空白点
@onready var texture_button: TextureButton = $TextureButton
var board_position:Vector2i ## 棋盘位置

func _ready() -> void:
	texture_button.pressed.connect(_on_empty_point_precess)

## 空白网格点击
func _on_empty_point_precess() -> void:
	print("点击空白点",board_position)