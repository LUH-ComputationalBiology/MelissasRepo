mutable struct Trebuchet
    counterweight::Float64
    release_angle::Float64
end

"""
Environment parameters.
"""
struct Environment
    wind::Float64
    target_distance::Float64
end

environment = Environment(0.5, 100.0)
trebuchet = Trebuchet(500, 0.25pi)
