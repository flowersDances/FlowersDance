extends Mover
class_name ChariotMover ## 车移动类

func move_piece(form: Vector2i, to: Vector2i, piece: Piece) -> bool:
	if !move_validate(form, to, piece): 
		return false
	var to_piece: Piece = GlobalCommon.pieces.get_piece_at_position(to)
	if to_piece: to_piece.died()	
	piece.move_to(to)
	return true

## 车移动规则验证
func move_validate(form: Vector2i, to: Vector2i, piece: Piece) -> bool:
	# 车只能横向或纵向移动，不能斜走
	if form.x != to.x and form.y != to.y:
		return false
	
	# 检查目标位置是否有己方棋子
	var to_piece: Piece = GlobalCommon.pieces.get_piece_at_position(to)
	if to_piece and to_piece.side == piece.side:
		return false
	
	# 检查移动路径上是否有其他棋子阻挡
	if form.x == to.x:  # 纵向移动
		var start_y = min(form.y, to.y)
		var end_y = max(form.y, to.y)
		for y in range(start_y + 1, end_y):
			if GlobalCommon.pieces.get_piece_at_position(Vector2i(form.x, y)):
				return false
	else:  # 横向移动
		var start_x = min(form.x, to.x)
		var end_x = max(form.x, to.x)
		for x in range(start_x + 1, end_x):
			if GlobalCommon.pieces.get_piece_at_position(Vector2i(x, form.y)):
				return false
	return true