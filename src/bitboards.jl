#useful for comparisons
const Bitboard = UInt64
const Empty = UInt64(0)
const Universe = UInt64(0xffffffffffffffff)

#masks- prevent prevent wrapping
const File_A = UInt64(0x0101010101010101)
const File_H = UInt64(0x8080808080808080)
const Rank_1 = UInt64(0x00000000000000ff)
const Rank_8 = UInt64(0xff00000000000000)

#bitboard single shift logic, plus deletion of a and h files preventing wrapping errors
shift_east(b::UInt64) = (b & ~File_H) << 1
shift_west(b::UInt64) = (b & ~File_A) >> 1
shift_south(b::UInt64) = b >> 8
shift_north(b::UInt64) = b << 8

#diagonal shifts
shift_ne(b::UInt64) = shift_north(shift_east(b))
shift_nw(b::UInt64) = shift_north(shift_west(b))
shift_se(b::UInt64) = shift_south(shift_east(b))
shift_sw(b::UInt64) = shift_south(shift_west(b))

#create a uint64 bitboard with only one square in question occupied
specific_sq(sq::Square) = UInt64(1) <<sq.index

#shift board with one value to the square in question, compare with board in question
is_occupied(board::UInt64, sq::Square) = board & specific_sq(sq) != 0

#extract all squares with present piece
function sq_with(i::UInt64)
    #initiate list of found locations in established type
    out_list = Square[]
    #loop over on bits
    while i != 0
        #locate lowest on bit
        x = trailing_zeros(i) 
        #add bit square location to list
        push!(out_list, Square(x))
        #turn off logged bit
        i &= i - 1
    end
    return(out_list)
end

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