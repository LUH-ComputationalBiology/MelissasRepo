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
"""
Environment parameters.
"""
struct Environment
    wind::Float64
    target_distance::Float64
end

environment = Environment(0.5, 100.0)
trebuchet = Trebuchet(500, 0.25pi);
