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

## 获取棋子阵容索引
static func sideIndex(side: String) -> int:
    match side:
        "red": return Side.RED
        "black": return Side.BLACK
        _:
            push_error("Invalid side string: " + side)
            return Side.NONE  # 默认值

## 获取棋子类型索引
static func typeIndex(type:String) -> int:
    match type:
        'RED_GENERAL': return Type.RED_GENERAL
        'RED_ADVISOR': return Type.RED_ADVISOR
        'RED_ELEPHANT':  return Type.RED_ELEPHANT
        'RED_HORSE': return Type.RED_HORSE
        'RED_CHARIOT': return Type.RED_CHARIOT
        'RED_CANNON': return Type.RED_CANNON
        'RED_SOLDIER': return Type.RED_SOLDIER

        'BLACK_GENERAL': return Type.BLACK_GENERAL
        'BLACK_ADVISOR': return Type.RED_ADVISOR
        'BLACK_ELEPHANT': return Type.BLACK_ELEPHANT
        'BLACK_HORSE': return Type.BLACK_HORSE
        'BLACK_CHARIOT': return Type.BLACK_CHARIOT
        'BLACK_CANNON': return Type.BLACK_CANNON
        'BLACK_SOLDIER': return Type.BLACK_SOLDIER
        _:
            push_error("Invalid type string: " + type)
            return Type.NONE  # 默认值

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