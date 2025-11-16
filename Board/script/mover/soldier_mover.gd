extends Mover
class_name SoldierMover ## 兵移动类

func move_piece(form: Vector2i, to: Vector2i, piece: Piece) -> bool:
	if !move_validate(form, to, piece): 
		return false
	piece.move_to(to)
	return true

## 兵移动规则验证
func move_validate(form: Vector2i, to: Vector2i, piece: Piece) -> bool:
	# 计算移动的横向和纵向距离
	var dx = abs(to.x - form.x)
	var dy = to.y - form.y
	
	# 根据红黑方调整方向
	if piece.side == PieceEnum.Side.RED:
		dy = -dy  # 红兵向上移动
	
	# 兵只能向前移动1格（过河前）
	# 或者向前、左右移动1格（过河后）
	if dx > 1 or dy > 1 or dy < 0:
		return false
	
	# 移动方向验证
	if dx == 0 and dy == 1:  # 向前移动
		pass  # 总是允许
	elif dx == 1 and dy == 0:  # 横向移动
		# 只有过河后才能横向移动
		if piece.side == PieceEnum.Side.RED:
			if form.y > 4:  # 红兵未过河
				return false
		else:
			if form.y < 5:  # 黑兵未过河
				return false
	else:
		return false  # 其他移动方式不允许
	
	# 检查目标位置是否有己方棋子
	var to_piece: Piece = GlobalCommon.pieces.get_piece_at_position(to)
	if to_piece and to_piece.side == piece.side:
		return false
	if to_piece: to_piece.died()
	return true