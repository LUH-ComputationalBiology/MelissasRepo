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

better_trebuchet = aim(imprecise_trebuchet, environment)
println("Old distance: ", shoot_distance(imprecise_trebuchet, environment),
    "\nNew distance: ", shoot_distance(better_trebuchet, environment)
)