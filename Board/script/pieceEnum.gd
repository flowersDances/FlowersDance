extends Node
class_name PieceEnum
## 棋子枚举
enum Type {
	NONE,

	RED_GENERAL,
	RED_ADVISOR,
	RED_ELEPHANT,
	RED_HORSE,
	RED_CHARIOT,
	RED_CANNON,
	RED_SOLDIER,

	BLACK_GENERAL,
	BLACK_ADVISOR,
	BLACK_ELEPHANT,
	BLACK_HORSE,
	BLACK_CHARIOT,
	BLACK_CANNON,
	BLACK_SOLDIER,
}

enum Side {
	NONE,
	RED,
	BLACK,
}


static func piecePrice(type:Type) -> int:
	var score: int = 0
	if (type == Type.RED_GENERAL or type == Type.BLACK_GENERAL): score = 10000
	if (type == Type.RED_ADVISOR or type == Type.BLACK_ADVISOR): score = 2
	if (type == Type.RED_ELEPHANT or type == Type.BLACK_ELEPHANT): score = 2
	if (type == Type.RED_HORSE or type == Type.BLACK_HORSE): score = 4
	if (type == Type.RED_CHARIOT or type == Type.BLACK_CHARIOT): score = 9
	if (type == Type.RED_CANNON or type == Type.BLACK_SOLDIER): score = 4
	if (type == Type.RED_SOLDIER or type == Type.BLACK_SOLDIER): score = 1
	return score
	
## 获取棋子阵容索引
static func sideIndex(side: String) -> int:
	match side:
		"red": return Side.RED
		"black": return Side.BLACK
		_:
			push_error("Invalid side string: " + side)
			return Side.NONE # 默认值

## 获取棋子类型索引
static func typeIndex(type: String) -> int:
	match type:
		'RED_GENERAL': return Type.RED_GENERAL
		'RED_ADVISOR': return Type.RED_ADVISOR
		'RED_ELEPHANT': return Type.RED_ELEPHANT
		'RED_HORSE': return Type.RED_HORSE
		'RED_CHARIOT': return Type.RED_CHARIOT
		'RED_CANNON': return Type.RED_CANNON
		'RED_SOLDIER': return Type.RED_SOLDIER

		'BLACK_GENERAL': return Type.BLACK_GENERAL
		'BLACK_ADVISOR': return Type.BLACK_ADVISOR
		'BLACK_ELEPHANT': return Type.BLACK_ELEPHANT
		'BLACK_HORSE': return Type.BLACK_HORSE
		'BLACK_CHARIOT': return Type.BLACK_CHARIOT
		'BLACK_CANNON': return Type.BLACK_CANNON
		'BLACK_SOLDIER': return Type.BLACK_SOLDIER
		_:
			push_error("Invalid type string: " + type)
			return Type.NONE # 默认值

## 判断棋子是否为红色
static func is_red(piece: PieceEnum) -> bool:
	return piece in [
		PieceEnum.Type.RED_GENERAL,
		PieceEnum.Type.RED_ADVISOR,
		PieceEnum.Type.RED_ELEPHANT,
		PieceEnum.Type.RED_HORSE,
		PieceEnum.Type.RED_CHARIOT,
		PieceEnum.Type.RED_CANNON,
		PieceEnum.Type.RED_SOLDIER
	]

## 棋子名称
static func pieceName(type: Type) -> String:
	match type:
		Type.RED_GENERAL: return "帅"
		Type.RED_ADVISOR: return "仕"
		Type.RED_ELEPHANT: return "相"
		Type.RED_HORSE: return "马"
		Type.RED_CHARIOT: return "车"
		Type.RED_CANNON: return "炮"
		Type.RED_SOLDIER: return "兵"

		Type.BLACK_GENERAL: return "将"
		Type.BLACK_ADVISOR: return "士"
		Type.BLACK_ELEPHANT: return "象"
		Type.BLACK_HORSE: return "马"
		Type.BLACK_CHARIOT: return "车"
		Type.BLACK_CANNON: return "炮"
		Type.BLACK_SOLDIER: return "卒"
		_:
			return "" # 默认值

## 棋子图片
static func pieceImg(type: Type) -> Resource:
	match type:
		Type.RED_GENERAL: return preload("res://Assets/pieces/red/Chinese-King-Red.png")
		Type.RED_ADVISOR: return preload("res://Assets/pieces/red/Chinese-Advisor-Red.png")
		Type.RED_ELEPHANT: return preload("res://Assets/pieces/red/Chinese-Elephant-Red.png")
		Type.RED_HORSE: return preload("res://Assets/pieces/red/Chinese-Horse-Red.png")
		Type.RED_CHARIOT: return preload("res://Assets/pieces/red/Chinese-Rook-Red.png")
		Type.RED_CANNON: return preload("res://Assets/pieces/red/Chinese-Cannon-Red.png")
		Type.RED_SOLDIER: return preload("res://Assets/pieces/red/Chinese-Pawn-Red.png")
	
		Type.BLACK_GENERAL: return preload("res://Assets/pieces/black/Chinese-King-Black.png")
		Type.BLACK_ADVISOR: return preload("res://Assets/pieces/black/Chinese-Advisor-Black.png")
		Type.BLACK_ELEPHANT: return preload("res://Assets/pieces/black/Chinese-Elephant-Black.png")
		Type.BLACK_HORSE: return preload("res://Assets/pieces/black/Chinese-Horse-Black.png")
		Type.BLACK_CHARIOT: return preload("res://Assets/pieces/black/Chinese-Rook-Black.png")
		Type.BLACK_CANNON: return preload("res://Assets/pieces/black/Chinese-Cannon-Black.png")
		Type.BLACK_SOLDIER: return preload("res://Assets/pieces/black/Chinese-Pawn-Black.png")
	return null

## FEN字符串映射棋子类型
static func fenToPieceType(type: Type) -> String:
	match type:
		Type.RED_GENERAL: return "K"
		Type.RED_ADVISOR: return "A"
		Type.RED_ELEPHANT: return "E"
		Type.RED_HORSE: return "H"
		Type.RED_CHARIOT: return "R"
		Type.RED_CANNON: return "C"
		Type.RED_SOLDIER: return "P"
	
		Type.BLACK_GENERAL: return "k"
		Type.BLACK_ADVISOR: return "a"
		Type.BLACK_ELEPHANT: return "e"
		Type.BLACK_HORSE: return "h"
		Type.BLACK_CHARIOT: return "r"
		Type.BLACK_CANNON: return "c"
		Type.BLACK_SOLDIER: return "p"
	return ""
