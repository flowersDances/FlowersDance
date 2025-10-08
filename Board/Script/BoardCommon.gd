extends Node2D

var unit_size = Vector2i(60,60)
var map_size = Vector2i(8,10)
var offset = Vector2i.ZERO

enum TURN {
	RED, ##红方
	BLACK ##黑方
} #回合
enum TYPE {
	GENERAL, ## 将/帅
	ADVISOR, ## 士/仕
	ELEPHANT, ## 象/相
	HORSE, ## 马
	CHARIOT, ## 车
	CANNON, ## 炮
	SOLDIER ## 兵/卒
}

## 棋子价值
const PIECE_VALUES={
	TYPE.GENERAL:1000,
	TYPE.ADVISOR:20,
	TYPE.ELEPHANT:20,
	TYPE.HORSE:40,
	TYPE.CHARIOT:90,
	TYPE.CANNON:45,
	TYPE.SOLDIER:10
}

func  _ready() -> void:
	center_offset()

# 居中偏移
func center_offset() -> void:
	var screen_size = get_viewport().get_visible_rect().size
	offset = Vector2i(
		(screen_size.x - (map_size.x * unit_size.x)) / 2,
		(screen_size.y - (map_size.y * unit_size.y)) / 2
	)

## 全局作边换网格坐标
func pos_to_grid_pos(pos:Vector2) -> Vector2i:
	pos.x=pos.x-offset.x
	pos.y=pos.y-offset.y
	var x=int(pos.x)/unit_size.x
	var y=int(pos.y)/unit_size.y
	if y>4: y-=1
	return Vector2i(x,y)
