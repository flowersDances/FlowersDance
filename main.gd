extends Node2D

const BOARD = preload("res://Board/scene/board.tscn") ## 棋盘场景
const BOARD_MANAGER = preload("res://Board/scene/board_manager.tscn") ## 棋盘管理器场景

func _ready() -> void:
	add_child(BOARD.instantiate())
	add_child(BOARD_MANAGER.instantiate())
