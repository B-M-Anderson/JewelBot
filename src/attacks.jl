
#pawn attacks table [side] [square]
const WHITE_PAWN_ATTACKS = [shift_ne(specific_sq(Square(n))) | shift_nw(specific_sq(Square(n))) for n in 0:63]
const BLACK_PAWN_ATTACKS = [shift_se(specific_sq(Square(n))) | shift_sw(specific_sq(Square(n))) for n in 0:63]

#king attack table
const KING_ATTACKS = [shift_ne(specific_sq(Square(n))) | shift_n(specific_sq(Square(n))) | shift_nw(specific_sq(Square(n))) | shift_e(specific_sq(Square(n))) | shift_w(specific_sq(Square(n))) | shift_se(specific_sq(Square(n))) | shift_s(specific_sq(Square(n))) | shift_sw(specific_sq(Square(n))) for n in 0:63]

#knight attack tables
const KNIGHT_ATTACKS = [shift_n(shift_ne(specific_sq(Square(n))) | shift_nw(specific_sq(Square(n)))) | shift_e(shift_ne(specific_sq(Square(n))) | shift_se(specific_sq(Square(n)))) |shift_s(shift_se(specific_sq(Square(n))) | shift_sw(specific_sq(Square(n)))) |shift_w(shift_nw(specific_sq(Square(n))) | shift_sw(specific_sq(Square(n)))) for n in 0:63]
