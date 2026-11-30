using Test
using JewelBot

#board based function tests
@testset "bitboards" begin
        #create random test board
    b = rand(UInt64)
        #shifts on an occupied line into board edge should result in an empty board
    @test JewelBot.shift_east(JewelBot.File_H) == JewelBot.Empty
    @test JewelBot.shift_west(JewelBot.File_A) == JewelBot.Empty
    @test JewelBot.shift_north(JewelBot.Rank_8) == JewelBot.Empty
    @test JewelBot.shift_south(JewelBot.Rank_1) == JewelBot.Empty

        #shift north then south should clear exclusively rank 8
    @test  JewelBot.shift_south(JewelBot.shift_north(b)) == (b & ~JewelBot.Rank_8)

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