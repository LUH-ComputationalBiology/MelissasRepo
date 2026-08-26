using MelissasPackage
using Test

@testset "Test target gets hit" begin
    environment = Environment(0.5, 100.0)
    imprecise_trebuchet = Trebuchet(500, 0.25pi)
    ϵ = 0.2
    better_trebuchet = aim(imprecise_trebuchet, environment; ϵ = ϵ)

    @test environment.target_distance - ϵ < shoot_distance(better_trebuchet, environment) < environment.target_distance + ϵ
end