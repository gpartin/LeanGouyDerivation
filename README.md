# Matter-wave Gouy phase on a cubic lattice

This Lean development starts from the unchanged C19Core action and uses the
free transverse centered update derived in LeanEhrenfestDerivation. A
three-dimensional Gaussian spectrum is prepared on the momentum torus. Its
two transverse directions are made broader in position space than the
resolved diffracting direction.

The central-site amplitude is divided by its own initial amplitude and by
the phase of the native zero-momentum mode. The comparison Gaussian gives
the principal phase `-arctan(time) / 2`. Here `time` is a dimensionless
spreading time, and the reference at one spreading time is `-pi / 8`.
The proof uses integer C19 update indices and no simulations.

- `Gouy.native_gouy_limit` proves convergence of the complex native center readout.
- `Gouy.native_gouy_angle` identifies its principal angle.
- `Gouy.finite_tick_eighth_phase` proves that sufficiently high integer
  resolutions meet any stated positive amplitude and angle tolerances.
- `Gouy.finite_readout_error` gives a finite-scale bound in terms of the
  retained momentum band, transverse spreading, and omitted Gaussian mass.

The finite-tick existence proof gives no earliest passing resolution.

## Reproduction

Run `python verify.py` at the repository root with the pinned Lean toolchain.
The audit builds every local proof module and rejects any declaration using
axioms outside Lean's standard foundations. See [the proof plan](STAGES.md)
for the exact dependency pins, framework hashes, and scope.

## References

- I. G. da Paz et al., [Experimental proposal for measuring the Gouy phase of matter waves](https://doi.org/10.1088/1367-2630/13/12/125005).
- [LeanAiryDerivation](https://github.com/gpartin/LeanAiryDerivation) for the native chart and uniform phase estimate.
- [LeanMoshinskyDerivation](https://github.com/gpartin/LeanMoshinskyDerivation) for the principal-branch Gaussian transform.
