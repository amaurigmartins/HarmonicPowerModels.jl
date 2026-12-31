# LineCableModels

[LineCableModels.jl](https://electa-git.github.io/LineCableModels.jl) computes
the lines and cables of a case from their geometry and materials. Its extension
for this package loads with both packages:

```julia
using HarmonicPowerModels, LineCableModels
```

It gives a method of [`UncertainLines`](@ref), described in the documentation of
LineCableModels.jl.

The scripts in `examples/rhhc` run on v0.4.0 of this package and v0.1 of
LineCableModels.jl, set in `examples/rhhc/Project.toml`. The register of lines
and cables they read is described in the
[documentation of v0.4.0](https://timmyfaraday.github.io/HarmonicPowerModels.jl/v0.4.0/linecablemodels/).
