
#
@enum PieceType PAWN=0 KNIGHT=1 BISHOP=2 ROOK=3 QUEEN=4 KING=5

#
struct Square
    index::UInt8
end

#find file or rank of given square
file_of(sq::Square) = mod(sq.index, 8) 
rank_of(sq::Square) = div(sq.index, 8)

#Find Square from input file & rank
sqffr(fileX, rankX) = Square(8 * rankX + fileX)

#new object holding all needed move info
struct Move
    data::UInt16
end

#14 move codes as symbolized in Move data
const QUIET = 0
const DOUBLE_PAWN_PUSH = 1
const KING_CASTLE = 2
const QUEEN_CASTLE = 3 
const CAPTURES = 4
const EP_CAPTURE = 5
const KNIGHT_PROMO = 8
const BISHOP_PROMO = 9
const ROOK_PROMO = 10
const QUEEN_PROMO = 11
const KNIGHT_PROMO_CAP = 12
const BISHOP_PROMO_CAP = 13
const ROOK_PROMO_CAP = 14
const QUEEN_PROMO_CAP = 15

#store move in UInt16 joining 6bits to, from . 4 bits code/flag
function build_move(from::Square, to::Square, code)
    movex::Move = Move(UInt16(from.index) | UInt16(to.index) << 6 | UInt16(code) << 12)
    return movex
end

move_from(m::Move) = Square(m.data & 0x003f)
move_to(m::Move) = Square((m.data >> 6) & 0x003f)
move_code(m::Move) = m.data >> 12
