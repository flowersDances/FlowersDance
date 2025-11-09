extends Node 
class_name Evaluate # 评估函数类

var pieces:Array[Piece]

## 局面分数评估
func evaluation(side:PieceEnum.Side) -> int:
	var score:int = 0
	for piece in pieces:
		if piece.side==side:
			pass
		if piece.side !=side:
			pass
	return 0;