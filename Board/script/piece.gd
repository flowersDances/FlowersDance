extends Node2D
class_name Piece
@onready var tagLabel: Label = $Tag

var piece_type:PieceEnum.Type ## 棋子类型
var side:PieceEnum.Side ## 棋子阵营
var board_position:Vector2i ## 棋盘位置
var is_selected:bool = false ## 是否被选中
var is_dead:bool = false ## 是否被吃掉
var tag:String ## 名称标签
## 初始化加载
func _ready():
	tagLabel.add_theme_color_override("font_color", Color.RED if side == PieceEnum.Side.RED else Color.BLACK)
	tagLabel.text=tag

## 移动到新的棋盘位置
func move_to(new_board_position:Vector2i):
	board_position = new_board_position
	position = GlobalCommon.get_world_position(board_position)
