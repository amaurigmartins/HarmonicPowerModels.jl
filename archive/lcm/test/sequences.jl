@testset "IEEE30 cable sequence references" begin
    # `scan.jl cases/ieee30-full.toml` with LCM 0.1.0, December 12, 2026, on
    # x86-64 Linux. Its last digit differs on Apple Silicon. The test compares
    # the values within a relative 1e-12.
    s = study("cases/ieee30-full.toml")
    p = nominal_point(s.box)
    checked = Set{String}()
    for line in eachline(joinpath(STUDIES, "output", "ieee30-full-sequences.csv"))
        fields = split(line, ',')
        startswith(fields[1], "U33-") || continue
        f = parse(Float64, fields[2])
        f in (50.0, 250.0, 350.0, 550.0, 650.0) || continue
        b = first(b for (b, row) in s.details if row.circuit == fields[1])
        actual = s.branches[b].zy(p, f)
        reference = parse.(Float64, fields[4:end])
        @test actual.zero.z ≈ complex(reference[1], reference[2]) rtol = 1e-12
        @test actual.positive.z ≈ complex(reference[3], reference[4]) rtol = 1e-12
        @test actual.zero.y ≈ complex(reference[5], reference[6]) rtol = 1e-12
        @test actual.positive.y ≈ complex(reference[7], reference[8]) rtol = 1e-12
        push!(checked, fields[1])
    end
    @test length(checked) == 4
end
