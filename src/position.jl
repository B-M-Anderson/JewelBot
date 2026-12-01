
# 1:8 boards 1:6 P,N,B,R,Q,K 7:8 W,B
# 1:64 squares, values 1:12 piece ID
struct Position
    boards::Vector{UInt64}
    mailbox::Vector{UInt8}
    wmove::Bool
    castling::UInt8
    ep_square::UInt8
    halfmove::UInt16
    fullmove::UInt16
    hash::UInt64
end

const tempFEN = "rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1"

#writing this was way worse than i thought for some reason. still need to get a little more comfortable coding ig
function pos_from_FEN(FENin)
    fields = split(FENin)
    boards = zeros(UInt64, 8)
    mailbox = zeros(UInt8, 64)
    castle::UInt8 = (0)
    
    if occursin("K", fields[3])
        castle |= 1
    end
    
    if occursin("Q", fields[3])
        castle |= 2
    end

    if occursin("k", fields[3])
        castle |= 4
    end

    if occursin("q", fields[3])
        castle |= 8
    end

    wmove = fields[2] == "w"
  
    if fields[4] == "-"
        ep = 64
    else 
        s = fields[4]
        ep_file = s[1] - 'a'
        ep_rank = s[2] - '1'
        ep = sqffr(ep_file, ep_rank).index
    end
  
    halfmove = parse(Int, fields[5])
    fullmove = parse(Int, fields[6])

    rank = 7
    file = 0

    for c in fields[1]
        if c == '/'
            rank -=1
            file = 0
        elseif isdigit(c) 
            file += parse(Int, c)
        else
            piece = findfirst(c, "PNBRQKpnbrqk")
            sq = sqffr(file, rank)
            mailbox[sq.index + 1] = piece
            boards[(piece - 1) % 6 + 1] |= specific_sq(sq)
            boards[div(piece - 1, 6) + 7] |= specific_sq(sq)
            file += 1
        end
    end
    hash = zobrist_hash(mailbox, wmove, castle, ep)
return Position(boards, mailbox, wmove, castle, ep, halfmove, fullmove, hash)
end

function pos_to_FEN(FENin)
    FENout = " " * " "

return FENout
end

#=
function pprint()
    while
        while 
            print
        end       
    end
end
=#