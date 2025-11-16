extends Mover
class_name HorseMover ## 马移动类

func move_piece(form: Vector2i, to: Vector2i, piece: Piece) -> bool:
	if !move_validate(form, to, piece):  return false
		
	var to_piece: Piece = GlobalCommon.pieces.get_piece_at_position(to)
	if to_piece: to_piece.died()
	
	piece.move_to(to)
	return true

## 马移动规则验证
func move_validate(form: Vector2i, to: Vector2i, piece: Piece) -> bool:
	# 计算移动的横向和纵向距离
	var dx = abs(to.x - form.x)
	var dy = abs(to.y - form.y)
	
	# 马走"日"字：横向1格纵向2格，或横向2格纵向1格
	if not ((dx == 1 and dy == 2) or (dx == 2 and dy == 1)):
		return false
	
	# 检查目标位置是否有己方棋子
	var to_piece: Piece = GlobalCommon.pieces.get_piece_at_position(to)
	if to_piece and to_piece.side == piece.side:
		return false
	
	# 检查蹩马腿
	# 如果横向移动1格纵向移动2格，检查纵向的中间位置
	if dx == 1 and dy == 2:
		var middle_y = form.y + (1 if to.y > form.y else -1)
		if GlobalCommon.pieces.get_piece_at_position(Vector2i(form.x, middle_y)):
			return false
	# 如果横向移动2格纵向移动1格，检查横向的中间位置
	elif dx == 2 and dy == 1:
		var middle_x = form.x + (1 if to.x > form.x else -1)
		if GlobalCommon.pieces.get_piece_at_position(Vector2i(middle_x, form.y)):
			return false
	return true