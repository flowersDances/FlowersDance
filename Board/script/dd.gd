extends Node2D
class_name AdaptiveChessBoard

# 棋盘参数
var board_cols: int = 9  # 9列
var board_rows: int = 9 #  9行
var cell_size: float = 0
var board_padding: float = 20  # 边距

func _ready():
	# 监听窗口大小变化
	get_tree().root.size_changed.connect(_on_window_size_changed)
	calculate_cell_size()
	queue_redraw()

func _on_window_size_changed():
	calculate_cell_size()
	queue_redraw()

func calculate_cell_size():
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
	draw_board_background(origin)
	draw_grid_lines(origin)
	draw_palaces(origin)
	draw_river_text(origin)

func draw_board_background(origin: Vector2):
	var board_rect = Rect2(
		origin,
		Vector2(board_cols * cell_size, board_rows * cell_size)
	)
	draw_rect(board_rect, Color("#DEB887"), true)
	
	# 绘制边框
	draw_rect(board_rect, Color.BLACK, false, 3.0)

func draw_grid_lines(origin: Vector2):
	var line_color = Color.BLACK
	var line_width = max(1.0, cell_size * 0.03)  # 线宽随棋盘缩放
	
	# 绘制横线
	for row in range(board_rows):
		var y = origin.y + row * cell_size
		var start_x = origin.x
		var end_x = origin.x + board_cols * cell_size
		draw_line(Vector2(start_x, y), Vector2(end_x, y), line_color, line_width)
	
	# 绘制竖线
	for col in range(board_cols):
		var x = origin.x + col * cell_size
		# 上半部分（将方）
		var upper_start_y = origin.y
		var upper_end_y = origin.y + 4 * cell_size
		draw_line(Vector2(x, upper_start_y), Vector2(x, upper_end_y), line_color, line_width)
		
		# 下半部分（帅方）
		var lower_start_y = origin.y + 5 * cell_size
		var lower_end_y = origin.y + board_rows * cell_size
		draw_line(Vector2(x, lower_start_y), Vector2(x, lower_end_y), line_color, line_width)

func draw_palaces(origin: Vector2):
	var point_radius = max(3, cell_size * 0.05)
	
	# 上方九宫格（将）
	var upper_palace_points = [
		Vector2(3, 0), Vector2(5, 0),
		Vector2(3, 2), Vector2(5, 2),
		Vector2(4, 1)
	]
	
	# 下方九宫格（帅）
	var lower_palace_points = [
		Vector2(3, 7), Vector2(5, 7),
		Vector2(3, 9), Vector2(5, 9),
		Vector2(4, 8)
	]
	
	# 绘制点
	for point in upper_palace_points + lower_palace_points:
		var world_pos = origin + Vector2(point.x * cell_size, point.y * cell_size)
		draw_circle(world_pos, point_radius, Color.BLACK)
	
	# 绘制九宫格斜线
	var palace_line_width = max(1.0, cell_size * 0.025)
	
	# 上方斜线
	draw_line(
		origin + Vector2(3 * cell_size, 0),
		origin + Vector2(5 * cell_size, 2 * cell_size),
		Color.BLACK, palace_line_width
	)
	draw_line(
		origin + Vector2(5 * cell_size, 0),
		origin + Vector2(3 * cell_size, 2 * cell_size),
		Color.BLACK, palace_line_width
	)
	
	# 下方斜线
	draw_line(
		origin + Vector2(3 * cell_size, 7 * cell_size),
		origin + Vector2(5 * cell_size, 9 * cell_size),
		Color.BLACK, palace_line_width
	)
	draw_line(
		origin + Vector2(5 * cell_size, 7 * cell_size),
		origin + Vector2(3 * cell_size, 9 * cell_size),
		Color.BLACK, palace_line_width
	)

func draw_river_text(origin: Vector2):
	var font = ThemeDB.fallback_font
	var font_size = max(12, cell_size * 0.4)  # 字体大小随棋盘缩放
	
	var river_text = "楚河        汉界"
	var text_size = font.get_string_size(river_text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size)
	
	var text_position = Vector2(
		origin.x + (board_cols * cell_size - text_size.x) / 2,
		origin.y + 4.5 * cell_size
	)
	
	draw_string(font, text_position, river_text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size, Color.RED)

# 坐标转换方法
func get_world_position(board_pos: Vector2i) -> Vector2:
	var origin = get_board_origin()
	return origin + Vector2(board_pos.x * cell_size, board_pos.y * cell_size)

func get_board_position(world_pos: Vector2) -> Vector2i:
	var origin = get_board_origin()
	var local_pos = world_pos - origin
	return Vector2i(
		clamp(floor(local_pos.x / cell_size), 0, board_cols - 1),
		clamp(floor(local_pos.y / cell_size), 0, board_rows - 1)
	)
