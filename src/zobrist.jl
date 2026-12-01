 using Random

#seed generator
const ZRNG = Xoshiro(144320)
#keys for each piece on each square, castaling combo, in passant file, and black to move
const Z_PIECE = rand(ZRNG, UInt64, 12, 64)
const Z_CASTLE = rand(ZRNG, UInt64, 16)
const Z_EP = rand(ZRNG, UInt64, 8)
const Z_SIDE = rand(ZRNG, UInt64)

#hash producing function
function zobrist_hash(mailbox, wmove, castle, ep)
    h = UInt64(0)

    #XOR in key for piece on each occupied square
    for i in 1:64
        if mailbox[i] != 0
            h ⊻= Z_PIECE[mailbox[i], i]
        end
    end

    #castling rights
    h ⊻= Z_CASTLE[castle + 1]

    #en passant if present
    if ep != 64
        h ⊻= Z_EP[ep % 8 + 1]
    end

    #side if black
    if !wmove
        h ⊻= Z_SIDE
    end

    return h

end
