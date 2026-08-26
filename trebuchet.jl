using Pkg
Pkg.activate(@__DIR__)

import Trebuchet as Trebuchets

mutable struct Trebuchet <: AbstractVector{Float64}
    counterweight::Float64
    release_angle::Float64
end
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