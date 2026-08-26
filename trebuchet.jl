using Pkg
Pkg.activate(@__DIR__)

import Trebuchet as Trebuchets
using ForwardDiff: gradient

mutable struct Trebuchet <: AbstractVector{Float64}
    counterweight::Float64
    release_angle::Float64
end
Trebuchet(x::AbstractArray) = Trebuchet(x[1], x[2])
function Base.size(trebuchet::Trebuchet)
    return (2,)
end
function Base.getindex(trebuchet::Trebuchet, i::Int)
    if i == 1
        return trebuchet.counterweight
    elseif i == 2
        return trebuchet.release_angle
    else
        error("Out of bounds access at position $i > 2.")
    end 
end
function Base.setindex!(trebuchet::Trebuchet, v, i::Int)
    if i == 1
        return trebuchet.counterweight = v
    elseif i == 2
        return trebuchet.release_angle = v
    else
        error("Out of bounds access at position $i > 2.")
    end 
end

"""
Environment parameters.
"""
struct Environment
    wind::Float64
    target_distance::Float64
end

environment = Environment(0.5, 100.0)
trebuchet = Trebuchet(500, 0.25pi);

# Named functions
#long form
function shoot_distance(windspeed, angle, weight)
    Trebuchets.shoot(windspeed, angle, weight)[2]
end
function shoot_distance(trebuchet::Trebuchet, environment::Environment)
    shoot_distance(environment.wind, trebuchet.release_angle, trebuchet.counterweight)
end
function shoot_distance(args...) # slurping
    Trebuchets.shoot(args...)[2] # splatting
end
#short form
shoot_distance(windspeed, angle, weight) = Trebuchets.shoot(windspeed, angle, weight)[2]

# Anonymous functions
# short form
(windspeed, angle, weight) -> Trebuchets.shoot(windspeed, angle, weight)[2]
# long form
function (windspeed, angle, weight)
    Trebuchets.shoot(windspeed, angle, weight)[2]
end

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