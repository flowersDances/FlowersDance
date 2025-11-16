extends Node
class_name Mover ## 移动类

var general_mover_script: GDScript = preload("res://Board/script/mover/general_mover.gd")
var chariot_mover_script: GDScript = preload("res://Board/script/mover/chariot_mover.gd")
var cannon_mover_script: GDScript = preload("res://Board/script/mover/cannon_mover.gd")
var horse_mover_script: GDScript = preload("res://Board/script/mover/horse_mover.gd")
var eleplant_mover_script: GDScript = preload("res://Board/script/mover/eleplant_mover.gd")
var advisor_mover_script: GDScript = preload("res://Board/script/mover/advisor_mover.gd")
var soldier_mover_script: GDScript = preload("res://Board/script/mover/soldier_mover.gd")
var general_mover: GeneralMover
var chariot_mover: ChariotMover
var cannon_mover: CannonMover
var horse_mover: HorseMover
var elephant_mover: ElephantMover
var advisor_mover: AdvisorMover
var soldier_mover: SoldierMover

func _ready() -> void:
	GlobalSignals.boardSignal.board_grid_point_clicked.connect(_on_board_grid_point_clicked)
	general_mover = general_mover_script.new()
	chariot_mover = chariot_mover_script.new()
	cannon_mover = cannon_mover_script.new()
	horse_mover = horse_mover_script.new()
	elephant_mover = eleplant_mover_script.new()
	advisor_mover = advisor_mover_script.new()
	soldier_mover = soldier_mover_script.new()

## 移动棋子接口 from: 起始位置 to: 目标位置 piece: 移动的棋子
func move_piece(form: Vector2i, to: Vector2i, piece: Piece) -> bool:
	var is_moved: bool = false
	match piece.piece_type:
		PieceEnum.Type.RED_GENERAL, PieceEnum.Type.BLACK_GENERAL:
			is_moved = general_mover.move_piece(form, to, piece)
		PieceEnum.Type.RED_CHARIOT, PieceEnum.Type.BLACK_CHARIOT:
			is_moved = chariot_mover.move_piece(form, to, piece)
		PieceEnum.Type.RED_CANNON, PieceEnum.Type.BLACK_CANNON:
			is_moved = cannon_mover.move_piece(form, to, piece)
		PieceEnum.Type.RED_HORSE, PieceEnum.Type.BLACK_HORSE:
			is_moved = horse_mover.move_piece(form, to, piece)
		PieceEnum.Type.RED_ELEPHANT, PieceEnum.Type.BLACK_ELEPHANT:
			is_moved = elephant_mover.move_piece(form, to, piece)
		PieceEnum.Type.RED_ADVISOR, PieceEnum.Type.BLACK_ADVISOR:
			is_moved = advisor_mover.move_piece(form, to, piece)
		PieceEnum.Type.RED_SOLDIER, PieceEnum.Type.BLACK_SOLDIER:
			is_moved = soldier_mover.move_piece(form, to, piece)
	return is_moved

## 棋盘点点击响应
func _on_board_grid_point_clicked(board_pos: Vector2i) -> void:
	print_debug("点击棋盘位置:", board_pos)
	var click_piece: Piece = GlobalCommon.pieces.get_piece_at_position(board_pos)
	if click_piece:
		# 检查是否是己方棋子
		if click_piece.side == GlobalCommon.current_side:
			GlobalCommon.from_piece = click_piece
			return


	# 检查是否有选中的棋子
	if not GlobalCommon.from_piece:
		# 如果棋子没有被选中设置选中状态
		var on_board_piece: Piece = GlobalCommon.pieces.get_piece_at_position(board_pos)
		GlobalCommon.from_piece = on_board_piece
		return
	if GlobalCommon.from_piece.is_dead: return
	# 执行移动
	var is_finish_move := move_piece(GlobalCommon.from_piece.board_position, board_pos, GlobalCommon.from_piece)
	if is_finish_move:
		GlobalCommon.from_piece = null # 重置选中棋子
		GlobalCommon.change_side() # 切换走棋方