extends Node

var board_cols: int = 8  # 8列
var board_rows: int = 9 #  9行
var cell_size: float= 77 # 棋盘网格大小
var board_background_color: Color = Color.BISQUE # 棋盘背景颜色
var board_origin:Vector2

func _ready() -> void:
	GlobalSignals.boardSignal.board_cell_changed_signal.connect(_on_board_cell_changed)
	GlobalSignals.boardSignal.board_origin_signal.connect(_on_board_origin)

## 接收网格大小更新
func  _on_board_cell_changed(board_cell_size:float) -> void:
	cell_size=board_cell_size
## 棋盘偏移
func _on_board_origin(origin:Vector2) -> void:
	board_origin=origin

## 棋盘坐标转为世界坐标
func get_world_position(board_pos: Vector2i) -> Vector2:
	return board_origin + Vector2(board_pos.x * cell_size, board_pos.y * cell_size)
