#useful for comparisons
const Bitboard = UInt64
const Empty = UInt64(0)
const Universe = UInt64(0xffffffffffffffff)

#masks- prevent prevent wrapping
const File_A = UInt64(0x0101010101010101)
const File_H = UInt64(0x8080808080808080)
const Rank_1 = UInt64(0x00000000000000ff)
const Rank_8 = UInt64(0xff00000000000000)

#create a uint64 bitboard with only one square in question occupied
specific_sq(sq::Square) = UInt64(1) <<sq.index

#shift board with one value to the square in question, compare with board in question
is_occupied(board::UInt64, sq::Square) = board & specific_sq(sq) != 0

#check and print occupancy for all 64 positions
function show_board(board::UInt64)
    for rank in 7:-1:0
        for file in 0:7
            if is_occupied(board, sqffr(file, rank))
                print(1)
            else
                print(0)
            end
        end
        println()
    end
end