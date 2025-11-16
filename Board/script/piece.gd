extends Node2D
class_name Piece
@onready var texture_button: TextureButton = $TextureButton

var piece_type:PieceEnum.Type ## 棋子类型
var side:PieceEnum.Side ## 棋子阵营
var board_position:Vector2i ## 棋盘位置
var is_selected:bool = false ## 是否被选中
var is_dead:bool = false ## 是否被吃掉
var piecePrice:int  ## 棋子价值
var fenChar:String = "" ## 棋子在FEN中的表示字符
var pos_code:int = -1 ## 棋子位置编码

func _ready() -> void:
	texture_button.set_texture_normal(PieceEnum.pieceImg(piece_type))
	piecePrice=PieceEnum.piecePrice(piece_type)
	get_pos_code() # 计算位置编码

## 移动到新的棋盘位置
func move_to(new_board_position:Vector2i):
	board_position = new_board_position
	position = GlobalCommon.get_world_position(board_position)

func _on_texture_button_pressed() -> void:
	print_debug("点击",fenChar,"位置:",board_position)

## 获取位置编码
func get_pos_code() -> int:
	return board_position.y + GlobalCommon.board_cols * board_position.x

func died() -> void:
	is_dead = true
	print_debug(fenChar,"被吃掉")
	queue_free()