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
@testset "attacks" begin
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