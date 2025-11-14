extends Node

var board_cols: int = 8 ## 9列
var board_rows: int = 9 ## 10行
var cell_size # 棋盘网格大小
var board_background_color: Color = Color.BISQUE # 棋盘背景颜色
var board_origin: Vector2 # 棋盘偏移
var board_scale: float = 1 # 棋盘缩放倍率
var halfmove_clock = 0   # 半回合计数（用于自然限着）
var fullmove_number= 0   # 完整回合数

func _ready() -> void:
	GlobalSignals.boardSignal.board_cell_changed_signal.connect(_on_board_cell_changed)
	GlobalSignals.boardSignal.board_origin_signal.connect(_on_board_origin)
	GlobalSignals.boardSignal.board_scale_changed.connect(_on_scale)

## 接收网格大小更新
func _on_board_cell_changed(board_cell_size: float) -> void:
	cell_size = board_cell_size
	# 更新棋子位置
	GlobalSignals.boardManagerSignal.piece_position_update_signal.emit()

## 棋盘偏移
func _on_board_origin(origin: Vector2) -> void:
	board_origin = origin

## 棋盘坐标转为世界坐标
func get_world_position(board_pos: Vector2i) -> Vector2:
	return board_origin + Vector2(board_pos.x * cell_size, board_pos.y * cell_size)

func _on_scale(scaleValue: float) -> void:
	board_scale = scaleValue
	# 更新棋子位置
	GlobalSignals.boardManagerSignal.piece_position_update_signal.emit()


## 在棋盘中查找棋子
func find_piece_by_board_pos(x: int, y: int, pieces: Array[Piece]) -> Piece:
	var tar_pos_code: int = y + board_cols * x
	if pieces.size() == 0:
		return null
	pieces.sort_custom(func(a: Piece, b: Piece) -> int:
		return a.pos_code - b.pos_code
	)
	for piece in pieces:
		if piece.pos_code > tar_pos_code:
			return null
		if piece.pos_code == tar_pos_code:
			return piece
	return null
