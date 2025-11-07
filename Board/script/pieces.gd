extends Node2D
class_name Pieces

var piece_scecne:PackedScene # 预加载棋子场景实例
var piece:Piece # 棋子脚本实例

func _init():
    piece_scecne = preload("res://Board/scene/piece.tscn")

## 初始化加载
func _ready():
    piece=piece_scecne.instantiate()