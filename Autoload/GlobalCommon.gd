extends Node

var board_cols: int = 9 ## 9列
var board_rows: int = 10 ## 10行
var cell_size # 棋盘网格大小
var board_background_color: Color = Color.BISQUE # 棋盘背景颜色
var board_origin: Vector2 # 棋盘偏移
var board_scale: float = 1 # 棋盘缩放倍率
var halfmove_clock = 0 # 半回合计数（用于自然限着）
var fullmove_number = 0 # 完整回合数
var current_side # 当前轮到哪一方走棋 0:红方 1:黑方
var from_piece: Piece = null # 记录上一个被选中的棋子
var pieces: Pieces

func _ready() -> void:
	GlobalSignals.boardSignal.board_cell_changed_signal.connect(_on_board_cell_changed)
	GlobalSignals.boardSignal.board_origin_signal.connect(_on_board_origin)
	GlobalSignals.boardSignal.board_scale_changed.connect(_on_scale)
	GlobalSignals.pieceManagerSignal.piece_selected_signal.connect(_on_piece_selected_signal)
	change_side() # 初始化当前走棋方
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

func _on_piece_selected_signal(piece: Piece) -> void:
	print("全局收到棋子选中信号:", piece)
	from_piece = piece

## 切换走棋方
func change_side() -> void:
	if current_side == PieceEnum.Side.RED:
		current_side = PieceEnum.Side.BLACK
		## 发送fen字符串更新信号
		print("切换到黑方走棋")
		print("当前FEN:",pieces.get_fen_str())
		
		halfmove_clock += 1
		fullmove_number += 1
	else:
		current_side = PieceEnum.Side.RED
		print("切换到红方走棋")
		halfmove_clock += 1

