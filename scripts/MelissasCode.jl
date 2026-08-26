using Pkg
Pkg.activate(@__DIR__)
using MelissasPackage

environment = Environment(0.5, 100.0)
trebuchet = Trebuchet(500, 0.25pi);

distance = shoot_distance(trebuchet, environment)

# Random search

environment = Environment(0.5, 100.0)
trebuchet = Trebuchet(rand() * 500, rand() * pi/2)
distances = [
    shoot_distance(Trebuchet(rand() * 500, rand() * pi/2), environment) for _ in 1:3
] # array comprehension

# Gradient descent

environment = Environment(0.5, 100.0)
imprecise_trebuchet = Trebuchet(500, 0.25pi)

function aim(trebuchet, environment; ϵ = 0.1, η = 0.05) # ϵ(\epsilon) and η(\eta) are keyword arguments
    better_trebuchet = copy(trebuchet)
    hit = x -> abs(shoot_distance([environment.wind, x[2], x[1]]) - environment.target_distance)
    while hit(better_trebuchet) > ϵ
        grad = gradient(
            hit,
            better_trebuchet
        )
        better_trebuchet = Trebuchet(better_trebuchet - 0.05 * grad)
    end
    return better_trebuchet
end

better_trebuchet = aim(imprecise_trebuchet, environment)
println("Old distance: ", shoot_distance(imprecise_trebuchet, environment),
    "\nNew distance: ", shoot_distance(better_trebuchet, environment)
)