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
## 缩放棋盘大小
func _on_scale(scaleValue: float) -> void:
	board_scale = scaleValue
	# 更新棋子位置
	GlobalSignals.boardManagerSignal.piece_position_update_signal.emit()
## 切换走棋方
func change_side() -> void:
	if current_side == PieceEnum.Side.RED:
		current_side = PieceEnum.Side.BLACK
		## 发送fen字符串更新信号
		print_debug("切换到黑方走棋")
		var fen_str:String=pieces.get_fen_str()
		fen_str=fen_str+" "+"w"+" - -"+" 0"+" "+str(fullmove_number)
		print_debug("完整FEN:",fen_str)
		GlobalSignals.boardManagerSignal.send_fen_string_signal.emit(fen_str)
		halfmove_clock += 1
		fullmove_number += 1
	else:
		current_side = PieceEnum.Side.RED
		print_debug("切换到红方走棋")
		halfmove_clock += 1