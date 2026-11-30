
struct SMagic 
    toSqBB::Vector{UInt64} #all possible atkboards dep on blockers
    innerBB::UInt64 #atks on empty board
    magic::UInt64
    shift::UInt
end

const BISHOP_MAGICS = Vector{SMagic}(undef, 64)
const ROOK_MAGICS = Vector{SMagic}(undef, 64)

#function 
#https://www.youtube.com/watch?v=pEPEWXiAqZs&t=80s