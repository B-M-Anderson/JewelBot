
#
@enum PieceColor WHITE=0 BLACK=1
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