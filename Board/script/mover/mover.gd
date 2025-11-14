extends Node
class_name Mover ## 移动类

var general_mover_script:GDScript = preload("res://Board/script/mover/general_mover.gd")
var general_mover:GeneralMover

func _ready() -> void:
	general_mover=general_mover_script.new()

## 移动棋子接口 from: 起始位置 to: 目标位置 piece: 移动的棋子
func move_piece(form: Vector2i, to: Vector2i,piece:Piece) -> void: 
	print("基础移动类")
	if piece.is_dead == false: 
		piece.is_selected=false
		return
	
	match piece.piece_type:
		PieceEnum.Type.RED_GENERAL,PieceEnum.Type.BLACK_GENERAL:
			general_mover.move_piece(form, to,piece)
		_:
			print("其他棋子移动逻辑待实现")	