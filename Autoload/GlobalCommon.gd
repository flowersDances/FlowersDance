extends Node

# var board_size: int = 9  # 9x9 的棋盘
var board_cols: int = 9  # 9列
var board_rows: int = 9 #  9行
var cell_size: int = 70 # 棋盘网格大小
var board_width: int = cell_size * board_rows # 棋盘宽度
var board_height: int = cell_size * board_cols # 棋盘长度
var board_background_color: Color = Color.BISQUE # 棋盘背景颜色


func get_board_origin() -> Vector2:
	var window_size = get_viewport().get_visible_rect().size
	# 居中显示
	return Vector2(
		(window_size.x - board_width) / 2,
		(window_size.y - board_height) / 2)

## 棋盘坐标转为世界坐标
func get_world_position(board_pos: Vector2i) -> Vector2:
	return get_board_origin() + Vector2(board_pos.x * cell_size, board_pos.y * cell_size)

## 世界坐标转为棋盘坐标
func get_board_position(world_pos: Vector2) -> Vector2i:
	var local_pos = world_pos - get_board_origin()
	return Vector2i(
		clamp(floor(local_pos.x / cell_size), 0, board_cols - 1),
		clamp(floor(local_pos.y / cell_size), 0, board_rows - 1)
	)
