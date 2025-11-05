extends Node2D

class_name piece

var piece_type:PieceEnum.Type ## 棋子类型
var side:PieceEnum.Side ## 棋子阵营
var board_position:Vector2i ## 棋盘位置
var is_selected:bool = false ## 是否被选中
var is_dead:bool = false ## 是否被吃掉


func _ready():
    pass