extends Node2D
@onready var grid: Node2D = $Grid

var board_padding: float = 20  # 边距
var board_cols: int = 9  # 9列
var board_rows: int = 10 # 10行
var cell_size: float = 0

func _ready() -> void:
	get_tree().root.size_changed.connect(_on_window_size_changed)


## 监听窗口变化
func _on_window_size_changed() -> void:
	calculate_cell_size()
	queue_redraw()
	
func calculate_cell_size() -> void:
	var window_size = get_viewport().get_visible_rect().size
	# 计算可用的棋盘区域（减去边距）
	var available_width = window_size.x - (2 * board_padding)
	var available_height = window_size.y - (2 * board_padding)
	
	 # 根据宽高比计算合适的单元格大小
	var width_based_cell = available_width / board_cols
	var height_based_cell = available_height / board_rows
	
	# 取较小值确保棋盘完全在窗口内
	cell_size = min(width_based_cell, height_based_cell)
	
	# 确保单元格大小是整数，避免模糊
	cell_size = floor(cell_size)

func get_board_origin() -> Vector2:
	var window_size = get_viewport().get_visible_rect().size
	var board_width = board_cols * cell_size
	var board_height = board_rows * cell_size
	
	# 居中显示
	return Vector2(
		(window_size.x - board_width) / 2,
		(window_size.y - board_height) / 2
	)
func _draw():
	var origin = get_board_origin()
	#draw_board_background(origin)
	#draw_grid_lines(origin)
	#draw_palaces(origin)
	#draw_river_text(origin)
