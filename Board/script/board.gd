extends Node2D
class_name AdaptiveChessBoard ## 棋盘绘制

# 棋盘参数
var board_cols:int
var board_rows:int
var default_cell_size:float = 0 # 网格带下
var cell_size:float # 当前网格
var board_width: float  # 棋盘宽度
var board_height: float  # 棋盘长度
var board_padding: float = 30  # 边距
var board_background_color:Color # 棋盘背景颜色
var origin:Vector2
var board_scale:float = 1
func _ready():
	board_cols = GlobalCommon.board_cols
	board_rows = GlobalCommon.board_rows 
	board_background_color = GlobalCommon.board_background_color
	
	# 监听窗口大小变化
	get_tree().root.size_changed.connect(_on_window_size_changed)
	calculate_cell_size()
	queue_redraw()

func _on_window_size_changed():
	calculate_board_scale() # 计算缩放倍率
	calculate_cell_size() # 第一次计算 获取缩放倍率
	queue_redraw()



func calculate_board_scale() -> void:
	var window_size = get_viewport().get_visible_rect().size
	# 根据宽高比计算合适的单元格大小
	var width_based_cell = window_size.x / board_cols
	var height_based_cell =  window_size.y / board_rows
	cell_size = min(width_based_cell, height_based_cell)
	cell_size = floor(cell_size)
	if default_cell_size == 0: default_cell_size=cell_size
	board_scale = cell_size/default_cell_size
	GlobalSignals.boardSignal.board_scale_changed.emit(board_scale)

func calculate_cell_size():
	var window_size = get_viewport().get_visible_rect().size
	
	# 计算可用的棋盘区域（减去边距）
	var available_width = window_size.x - (2 * board_padding * board_scale)
	var available_height = window_size.y - (2 * board_padding * board_scale)
	
	# 根据宽高比计算合适的单元格大小
	var width_based_cell = available_width / board_cols
	var height_based_cell = available_height / board_rows
	
	# 取较小值确保棋盘完全在窗口内
	cell_size = min(width_based_cell, height_based_cell)
	
	# 确保单元格大小是整数，避免模糊
	cell_size = floor(cell_size)
	if default_cell_size == 0: default_cell_size=cell_size
	
	# 更新棋盘尺寸
	board_width = cell_size * board_cols
	board_height = cell_size * board_rows
	
	# 更新原点位置
	origin = get_board_origin()
	GlobalSignals.boardSignal.board_origin_signal.emit(origin)
	GlobalSignals.boardSignal.board_cell_changed_signal.emit(cell_size)

func _draw():
	draw_board_background()
	draw_grid_lines()
	draw_palaces()
	draw_river_text()

func draw_board_background():
	var board_rect = Rect2(
		origin,
		Vector2(board_width, board_height)
	)
	# 绘制背景
	draw_rect(board_rect, board_background_color, true)
	# 绘制边框
	draw_rect(board_rect, Color.BLACK, false, 2.0)

func draw_grid_lines():
	var line_color = Color.BLACK
	var line_width = max(1.0, cell_size * 0.03)  # 线宽随棋盘缩放
	
	# 绘制横线
	for row in range(board_rows + 1):
		var y = origin.y + row * cell_size
		var start_x = origin.x
		var end_x = origin.x + board_width
		draw_line(Vector2(start_x, y), Vector2(end_x, y), line_color, line_width)
	
	# 绘制竖线
	for col in range(board_cols + 1):
		var x = origin.x + col * cell_size
		
		# 完整竖线（除了河界部分）
		if col == 0 || col == board_cols:
			# 边框竖线画完整
			var start_y = origin.y
			var end_y = origin.y + board_height
			draw_line(Vector2(x, start_y), Vector2(x, end_y), line_color, line_width)
		else:
			# 上半部分（将方）
			var upper_start_y = origin.y
			var upper_end_y = origin.y + 4 * cell_size
			draw_line(Vector2(x, upper_start_y), Vector2(x, upper_end_y), line_color, line_width)
			
			# 下半部分（帅方）
			var lower_start_y = origin.y + 5 * cell_size
			var lower_end_y = origin.y + board_height
			draw_line(Vector2(x, lower_start_y), Vector2(x, lower_end_y), line_color, line_width)

func draw_palaces():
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

func draw_river_text():
	var font = ThemeDB.fallback_font
	var font_size = max(12, cell_size * 0.4)  # 字体大小随棋盘缩放
	
	var river_text = "楚河                               汉界"
	var text_size = font.get_string_size(river_text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size)
	
	var text_position = Vector2(
		origin.x + (board_width - text_size.x) / 2,
		origin.y + 4.8 * cell_size - font_size / 2
	)
	
	draw_string(font, text_position, river_text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size, Color.RED)

func get_board_origin() -> Vector2:
	var window_size = get_viewport().get_visible_rect().size
	# 居中显示
	return Vector2(
		(window_size.x - board_width) / 2,
		(window_size.y - board_height) / 2
	)
