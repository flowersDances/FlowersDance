extends Node2D

const BOARD = preload("res://Board/scene/board.tscn") ## 棋盘场景

func _ready() -> void:
	add_child(BOARD.instantiate())
