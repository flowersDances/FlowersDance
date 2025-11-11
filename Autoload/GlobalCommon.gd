extends Node

var board_cols: int = 8 ## 8列
var board_rows: int = 9 ## 9行
var cell_size # 棋盘网格大小
var board_background_color: Color = Color.BISQUE # 棋盘背景颜色
var board_origin: Vector2 # 棋盘偏移
var board_scale: float = 1 # 棋盘缩放倍率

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
	var tar_pos_code: int = GlobalCommon.board_cols * x + y
	if pieces.size() == 0:
		return null
	var index = pieces.bsearch_custom(tar_pos_code, func(target_piece: Piece, piece: Piece):
		if target_piece.pos_code < piece.pos_code:
			return -1
		elif target_piece.pos_code > piece.pos_code:
			return 1
		else:
			return 0
	)
	if index < pieces.size() and pieces[index].pos_code == tar_pos_code:
		return pieces[index]
	return null