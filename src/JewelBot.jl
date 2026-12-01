module JewelBot
export  Square, file_of, rank_of, sqffr,
    shift_n, shift_s, shift_e, shift_w, shift_ne, shift_nw, shift_se, shift_sw,
    specific_sq, is_occupied, sq_with, show_board,
    ray_from, getPosRayAtk, getNegRayAtk,
    WHITE_PAWN_ATTACKS, BLACK_PAWN_ATTACKS, KING_ATTACKS, KNIGHT_ATTACKS,
    ATK_N, ATK_E, ATK_NE, ATK_NW, ATK_S, ATK_W, ATK_SE, ATK_SW, rook_attacks, 
    bishop_attacks, queen_attacks, dumb_queen_attack, dumb_rook_attack, dumb_bishop_attack, 
    pos_from_FEN, pos_to_FEN, tempFEN, pprint, Move, build_move, move_from, move_to, move_code, DOUBLE_PAWN_PUSH

    include("types.jl")
    include("bitboards.jl")
    include("attacks.jl")
    include("zobrist.jl")
    include("position.jl")
    include("makemove.jl")

end # module JewelBot
