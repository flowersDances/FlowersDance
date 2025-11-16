extends Mover
class_name AdvisorMover ## 士移动类

func move_piece(form: Vector2i, to: Vector2i, piece: Piece) -> bool:
	if !move_validate(form, to, piece): 
		return false
	var to_piece: Piece = GlobalCommon.pieces.get_piece_at_position(to)
	if to_piece: to_piece.died()

	piece.move_to(to)
	return true

## 士移动规则验证
func move_validate(form: Vector2i, to: Vector2i, piece: Piece) -> bool:
	# 士只能斜走，每次移动1格
	var dx = abs(to.x - form.x)
	var dy = abs(to.y - form.y)
	
	if dx != 1 or dy != 1:
		return false
	
	# 检查是否在九宫格内
	if to.x < 3 or to.x > 5:
		return false
	
	if piece.side == PieceEnum.Side.RED:
		if to.y < 7 or to.y > 9:  # 红方九宫格
			return false
	else:
		if to.y < 0 or to.y > 2:  # 黑方九宫格
			return false
	
	# 检查目标位置是否有己方棋子
	var to_piece: Piece = GlobalCommon.pieces.get_piece_at_position(to)
	if to_piece and to_piece.side == piece.side:
		return false
	return true