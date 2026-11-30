    # Precalculated
#pawn attacks table [side] [square]
const WHITE_PAWN_ATTACKS = [shift_ne(specific_sq(Square(n))) | shift_nw(specific_sq(Square(n))) for n in 0:63]
const BLACK_PAWN_ATTACKS = [shift_se(specific_sq(Square(n))) | shift_sw(specific_sq(Square(n))) for n in 0:63]

#king attack table
const KING_ATTACKS = [shift_ne(specific_sq(Square(n))) | shift_n(specific_sq(Square(n))) | shift_nw(specific_sq(Square(n))) | shift_e(specific_sq(Square(n))) | shift_w(specific_sq(Square(n))) | shift_se(specific_sq(Square(n))) | shift_s(specific_sq(Square(n))) | shift_sw(specific_sq(Square(n))) for n in 0:63]

#knight attack tables
const KNIGHT_ATTACKS = [shift_n(shift_ne(specific_sq(Square(n))) | shift_nw(specific_sq(Square(n)))) | shift_e(shift_ne(specific_sq(Square(n))) | shift_se(specific_sq(Square(n)))) |shift_s(shift_se(specific_sq(Square(n))) | shift_sw(specific_sq(Square(n)))) |shift_w(shift_nw(specific_sq(Square(n))) | shift_sw(specific_sq(Square(n)))) for n in 0:63]

#ray maker inputs: square, shift direction (shift_e, shift_n, etc)
function ray_from(sq, dir)
    ray::UInt64 = specific_sq(Square(sq))
    before = UInt64(0)
    while ray != before
        before = ray
        ray |= dir(ray)
    end
    return ray & ~specific_sq(Square(sq))
end

#ray attacks +
const ATK_N = [ray_from(n, shift_n) for n in 0:63]
const ATK_E = [ray_from(n, shift_e) for n in 0:63]
const ATK_NE = [ray_from(n, shift_ne) for n in 0:63]
const ATK_NW = [ray_from(n, shift_nw) for n in 0:63]

#ray attacks -
const ATK_S = [ray_from(n, shift_s) for n in 0:63]
const ATK_W = [ray_from(n, shift_w) for n in 0:63]
const ATK_SE = [ray_from(n, shift_se) for n in 0:63]
const ATK_SW = [ray_from(n, shift_sw) for n in 0:63]

    #Active Functions
