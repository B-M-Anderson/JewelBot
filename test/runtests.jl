using Test
using JewelBot

#board based function tests
@testset "bitboards" begin
        #create random test board
    b = rand(UInt64)
        #shifts on an occupied line into board edge should result in an empty board
    @test JewelBot.shift_e(JewelBot.File_H) == JewelBot.Empty
    @test JewelBot.shift_w(JewelBot.File_A) == JewelBot.Empty
    @test JewelBot.shift_n(JewelBot.Rank_8) == JewelBot.Empty
    @test JewelBot.shift_s(JewelBot.Rank_1) == JewelBot.Empty

        #shift north then south should clear exclusively rank 8
    @test  JewelBot.shift_s(JewelBot.shift_n(b)) == (b & ~JewelBot.Rank_8)

        #on log funciton validation
    found = JewelBot.sq_with(b)
    @test length(found) == count_ones(b)
    @test allunique(found)
        #for every sq in found, check is_occupied against b 
    @test all(sq -> JewelBot.is_occupied(b, sq), found)
end

#single square based function tests
@testset "squares" begin
    #validate sqffr function
    @test JewelBot.sqffr(4,3).index == 28
end

#simple test set to evaluate tables
@testset "simpleAttacks" begin
    #knight attacks corner b1 center
    @test count_ones(JewelBot.KNIGHT_ATTACKS[1]) == 2 #a1
    @test count_ones(JewelBot.KNIGHT_ATTACKS[2]) == 3 #b1
    @test count_ones(JewelBot.KNIGHT_ATTACKS[28]) == 8 #d4

    #king corners center
    @test count_ones(JewelBot.KING_ATTACKS[1]) == 3        #a1
    @test count_ones(JewelBot.KING_ATTACKS[64]) == 3       #h8
    @test count_ones(JewelBot.KING_ATTACKS[28]) == 8       #d4

    #pawns center edges
    @test count_ones(JewelBot.WHITE_PAWN_ATTACKS[29]) == 2   # e4
    @test count_ones(JewelBot.WHITE_PAWN_ATTACKS[25]) == 1   # a4
    @test count_ones(JewelBot.WHITE_PAWN_ATTACKS[62]) == 0
    @test count_ones(JewelBot.BLACK_PAWN_ATTACKS[1]) == 0   # h4
    @test count_ones(JewelBot.BLACK_PAWN_ATTACKS[37]) == 2   # e5
    @test count_ones(JewelBot.BLACK_PAWN_ATTACKS[9]) == 1
end

@testset "sliders" begin
    empty = UInt64(0)
    d4 = Square(27)

    #empty board
    @test all(n -> count_ones(rook_attacks(Square(n), empty)) == 14, 0:63)
    @test count_ones(bishop_attacks(Square(0), empty)) == 7
    @test count_ones(bishop_attacks(d4, empty)) == 13
    @test count_ones(queen_attacks(d4, empty)) == 27

    #blockers on d6, f4, d2, f6, b2
    occ = empty
    for i in (43, 29, 11, 45, 9)
        occ |= specific_sq(Square(i))
    end
    @test count_ones(rook_attacks(d4, occ)) == 9
    @test count_ones(bishop_attacks(d4, occ)) == 10
    @test count_ones(queen_attacks(d4, occ)) == 19
end

@testset "truSlide vs dumbRef" begin
    rook_bad = 0
    bishop_bad = 0
    queen_bad = 0

    for _ in 1:100_000
        sq = Square(rand(0:63))
        occ = rand(UInt64) & rand(UInt64)

        rook_bad += rook_attacks(sq, occ) != dumb_rook_attack(occ, sq)
        bishop_bad += bishop_attacks(sq, occ) != dumb_bishop_attack(occ, sq)
        queen_bad += queen_attacks(sq, occ) != dumb_queen_attack(occ, sq)
    end

    @test rook_bad == 0
    @test bishop_bad == 0
    @test queen_bad == 0
end

@testset "FEN round trip" begin
    fens = [
        tempFEN,
        "r3k2r/p1ppqpb1/bn2pnp1/3PN3/1p2P3/2N2Q1p/PPPBBPPP/R3K2R w KQkq - 0 1",
        "8/2p5/3p4/KP5r/1R3p1k/8/4P1P1/8 w - - 0 1",
        "r3k2r/Pppp1ppp/1b3nbN/nP6/BBP1P3/q4N2/Pp1P2PP/R2Q1RK1 w kq - 0 1",
        "rnbq1k1r/pp1Pbppp/2p5/8/2B5/8/PPP1NnPP/RNBQK2R w KQ - 1 8",
    ]
    for s in fens
        @test pos_to_FEN(pos_from_FEN(s)) == s
    end
end
