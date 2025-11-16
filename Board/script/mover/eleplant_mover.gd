extends Mover
class_name ElephantMover ## 象移动类

func move_piece(form: Vector2i, to: Vector2i, piece: Piece) -> bool:
	if !move_validate(form, to, piece): 
		return false
	var to_piece: Piece = GlobalCommon.pieces.get_piece_at_position(to)
	if to_piece: to_piece.died()
	piece.move_to(to)
	return true

## 象移动规则验证
func move_validate(form: Vector2i, to: Vector2i, piece: Piece) -> bool:
	# 象走"田"字：横向移动2格，纵向移动2格
	var dx = abs(to.x - form.x)
	var dy = abs(to.y - form.y)
	
	if dx != 2 or dy != 2:
		return false
	
	# 检查象眼（田字中心）是否有棋子阻挡
	var eye_x:int = form.x + (to.x - form.x) / 2
	var eye_y:int = form.y + (to.y - form.y) / 2
	if GlobalCommon.pieces.get_piece_at_position(Vector2i(eye_x, eye_y)):
		return false
	
	# 检查是否在棋盘范围内
	if to.x < 0 or to.x > 8 or to.y < 0 or to.y > 9:
		return false
	
	# 检查是否过河
	if piece.side == PieceEnum.Side.RED:
		if to.y < 5:  # 红象不能过河
			return false
	else:
		if to.y > 4:  # 黑象不能过河
			return false
	
	# 检查目标位置是否有己方棋子
	var to_piece: Piece = GlobalCommon.pieces.get_piece_at_position(to)
	if to_piece and to_piece.side == piece.side:
		return false
	return true