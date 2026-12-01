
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

const PIECE_CHARS = "PNBRQKpnbrqk"
const tempFEN = "rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1"

#writing this was way worse than i thought for some reason. still need to get a little more comfortable coding ig
function pos_from_FEN(FENin)
    fields = split(FENin)
    boards = zeros(UInt64, 8)
    mailbox = zeros(UInt8, 64)
    castle::UInt8 = (0)
    
    #determining easy ones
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

    #place pieces
    for c in fields[1]
        if c == '/'
            rank -=1
            file = 0
        elseif isdigit(c) 
            file += parse(Int, c)
        else
            piece = findfirst(c, PIECE_CHARS)
            sq = sqffr(file, rank)
            mailbox[sq.index + 1] = piece
            boards[(piece - 1) % 6 + 1] |= specific_sq(sq)
            boards[div(piece - 1, 6) + 7] |= specific_sq(sq)
            file += 1
        end
    end

    #make hash
    hash = zobrist_hash(mailbox, wmove, castle, ep)
return Position(boards, mailbox, wmove, castle, ep, halfmove, fullmove, hash)
end

function pos_to_FEN(pos::Position)
    FENout = ""
    
    for rank in 7:-1:0
        empty = 0
        for file in 0:7
            piece = pos.mailbox[sqffr(file, rank).index + 1]
            if piece == 0
                empty +=1
            else
                if empty > 0 
                   FENout *= string(empty) 
                   empty = 0
                end

                FENout *= string(PIECE_CHARS[piece])
            end
        end

        if empty > 0
            FENout*=string(empty)
        end
        if rank > 0
            FENout*="/"
        end
    end
    FENout *= " "

    #side to move
    FENout *= pos.wmove ? "w " : "b "

    #castling !new trick
    for (i, letter) in enumerate("KQkq")
        if pos.castling & (1 << (i - 1)) != 0
            FENout *= letter
        end
    end

    if pos.castling == 0
        FENout *= "-"
    end

    FENout *= " "

    #en passant target sq
    if pos.ep_square == 64
        FENout *= "-"
    else 
        FENout *= string('a' + pos.ep_square % 8, div(pos.ep_square, 8) + 1)
    end

    FENout *= " "

    #halfmove
    #fullmove
    FENout *= join((pos.halfmove, pos.fullmove), " ")

return FENout
end


function pprint(pos::Position)
    for rank in 7:-1:0
        for file in 0:7
            piece = pos.mailbox[sqffr(file, rank).index + 1]
            print(piece == 0 ? '.' : PIECE_CHARS[piece], " ")
        end
        println()
    end
end
