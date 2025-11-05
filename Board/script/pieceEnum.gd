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
    RED,
    BLACK,
}

## 判断棋子是否为红色
func is_red(piece: PieceEnum) -> bool:
    return piece in [
        PieceEnum.Type.RED_GENERAL,
        PieceEnum.Type.RED_ADVISOR,
        PieceEnum.Type.RED_ELEPHANT,
        PieceEnum.Type.RED_HORSE,
        PieceEnum.Type.RED_CHARIOT,
        PieceEnum.Type.RED_CANNON,
        PieceEnum.Type.RED_SOLDIER
    ]