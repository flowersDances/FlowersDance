extends Node2D
class_name Piece
@onready var texture_button: TextureButton = $TextureButton

var piece_type:PieceEnum.Type ## 棋子类型
var side:PieceEnum.Side ## 棋子阵营
var board_position:Vector2i ## 棋盘位置
var is_selected:bool = false ## 是否被选中
var is_dead:bool = false ## 是否被吃掉
var tag:String ## 名称标签
var piecePrice:int  ## 棋子价值

func _ready() -> void:
	texture_button.set_texture_normal(PieceEnum.pieceImg(piece_type))
	piecePrice=PieceEnum.piecePrice(piece_type)

## 移动到新的棋盘位置
func move_to(new_board_position:Vector2i):
	board_position = new_board_position
	position = GlobalCommon.get_world_position(board_position)

func _on_texture_button_pressed() -> void:
	print("点击",tag)
