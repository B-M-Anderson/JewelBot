using Test
using JewelBot

#board based function tests
@testset "bitboards" begin
    

end

#single square based function tests
@testset "squares" begin
    #validate sqffr function
    @test JewelBot.sqffr(4,3).index == 28
end