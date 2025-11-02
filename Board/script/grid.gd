extends Node2D

var color:Color

func _ready() -> void:
	queue_redraw() # 请求绘制

func _draw() -> void:
	draw_line(Vector2(0, 0), Vector2(100, 100), Color.RED, 2.0)
