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

const sentinalPos = specific_sq(Square(63))
const sentinalNeg = specific_sq(Square(0))

    #Active Functions

#Positive ray attack selection and remove post-blocker squares
    function getPosRayAtk(occ, ATK_X, sq::Square)
        #look up pre-calculated empty board ray
        attack = ATK_X[sq.index + 1]
        #keep only the bits in both the fully occupied board and the attack board
        blocker = occ & attack
        #add a fake blocker on H8, then search to find the earliest blocker the ray hits
        n = trailing_zeros(blocker | sentinalPos)
    #take the ray going in the same direction, starting one past the blocker, and compare to the attack
    #bits in both are removed, leaving the final trimmed attack ray
    return xor(attack, ATK_X[n + 1])
end

#Negative ray attack selection and remove post-blocker squares
    function getNegRayAtk(occ, ATK_X, sq::Square)
        attack = ATK_X[sq.index + 1]
        blocker = occ & attack
        n = 63 - leading_zeros(blocker | sentinalNeg)
    return xor(attack, ATK_X[n + 1])
end

#piece specific attack ray Functions
const ATKs = (ATK_N, ATK_NE, ATK_E, ATK_NW, ATK_S, ATK_SE, ATK_W, ATK_SW)

#queen
function queen_attacks(sq, occ)
    attack_out = UInt64(0)
    for n in 1:4
    attack_out |= getPosRayAtk(occ,ATKs[n],sq) | getNegRayAtk(occ,ATKs[n+4],sq)
    end
    return attack_out
end

#rook 
function rook_attacks(sq, occ)
    attack_out = UInt64(0)
    for n in 1:2
    attack_out |= getPosRayAtk(occ,ATKs[2n-1],sq) | getNegRayAtk(occ,ATKs[2n+3],sq)
    end
    return attack_out
end

#bishop
function bishop_attacks(sq, occ)
    attack_out = UInt64(0)
    for n in 1:2
    attack_out |= getPosRayAtk(occ,ATKs[2n],sq) | getNegRayAtk(occ,ATKs[2n+4],sq)
    end
    return attack_out
end


#looping attack bitmap Functions
#const shifts = (shift_n, shift_e, shift_s, shift_w, shift_ne, shift_nw, shift_se, shift_sw)

#rook 1234
function dumb_rook_attack(occ, sq)
    attack_out = UInt64(0)
    for d in 1:4
    current = shifts[d](specific_sq(sq))

    while (occ | current) != occ
        attack_out |= current
        current = shifts[d](current)
    end
    attack_out |= current
end
    return attack_out
end

#bishop 5678
function dumb_bishop_attack(occ, sq)
    attack_out = UInt64(0)
    for d in 5:8
    current = shifts[d](specific_sq(sq))

    while (occ | current) != occ
        attack_out |= current
        current = shifts[d](current)
    end
    attack_out |= current
end
    return attack_out
end

#queen 12345678
function dumb_queen_attack(occ, sq)
    attack_out = UInt64(0)
    for d in 1:8
    current = shifts[d](specific_sq(sq))

    while (occ | current) != occ
        attack_out |= current
        current = shifts[d](current)
    end
    attack_out |= current
end
    return attack_out
end