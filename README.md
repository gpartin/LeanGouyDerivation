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

The explicit certificate uses resolution 100,000 and timestep
`19 / (6 * 10^10)` in native units. It bounds the normalized amplitude
below by `0.49` and the phase error above by `0.002` radians at every
integer tick from zero through `10^20`, for either fixed preparation.
The one-axis endpoint is within that error of `-pi / 8`. Resolving a
second direction with equal Gaussian width gives the `-pi / 4` endpoint.
`Gouy.fixed_window_order` certifies strict phase ordering when the separation
of two reference angles exceeds their combined error allowance.

The explicit resolution is a sufficient witness.

## Independent continuum target

The direct TauCeti Gaussian Schrödinger propagator is pinned to
[`8da081f38942c3b2b4930ac863f772106d6ef9d8`](https://github.com/TauCetiProject/TauCeti/blob/8da081f38942c3b2b4930ac863f772106d6ef9d8/TauCeti/Analysis/PDE/Schrodinger/Gaussian.lean).
The new `TauCetiBridge.lean` identifies the unique continuous representative
of the actual evolved one-dimensional L2 Gaussian equivalence class, so its
center is evaluated on the continuous function rather than an arbitrary L2
pointwise representative. The native detector compares with its normalized
center at dimensionless spreading time `time = 4*c*T`, where `c > 0` is
the reference Gaussian width parameter and `T` the independent Schrödinger
propagator time. The sign, complex power branch, and positive real initial
normalization are explicit.

- `Gouy.native_gouy_to_tauceti_center`: convergence to the actual independent
  Gaussian representative's normalized center under `0 < 4*c*T <= 1`.
- `Gouy.native_gouy_to_tauceti_angle`: its principal argument and native angle
  convergence.
- `Gouy.native_tauceti_one_spreading_witness`: arbitrarily accurate nonzero
  native integer-tick readouts at the independently certified center
  with `c = 1`, `T = 1/4`.

This is a central readout in a prepared, one-axis free tangent limit, not
general L2 propagator convergence or experimental validation. It does not
change the original action, native root, or Gaussian preparation. The
published v1.0 preprint remains its original historical source snapshot.

## LeanPool acceptance and exact scope

[LeanPool PR #1815](https://github.com/LeanPool/lean-pool/pull/1815) merged on
January 1, 2027 UTC. Its [accepted card](https://github.com/LeanPool/lean-pool/blob/07fe0e3ebed7c955ab7b8c6a91bfcee98bce5293/LeanPool/projects/gaussian-matter-wave-gouy-phase.yaml)
cites owner proof commit `c3575d0d4851de013b227e7c23e6bcc2e58c912f`.
All nineteen submitted content blobs matched the accepted merge exactly;
there were no post-submission maintainer changes. The accepted port's
relevant proof-only compatibility changes (current Mathlib lemma names,
explicit real/imaginary subtraction rewrites, explicit case splits and
removal of the no-longer-needed scoped heartbeat option) have been aligned
here without changing any theorem statement or dependency pin. The
port's module/import layout and challenge scaffold are specific to LeanPool.

The accepted eight results are `native_gouy_limit`, `certified_window_angle`,
`explicit_one_axis_tick`, `explicit_two_axis_tick`,
`tauGaussianRepresentative_existsUnique`, `native_gouy_to_tauceti_center`,
`native_gouy_to_tauceti_angle`, and `native_tauceti_one_spreading_witness`.
The independent propagator comparison is the one-axis central amplitude
and principal phase at `0 < 4*c*T <= 1`, not arbitrary L2 propagation,
a physical optical beam or a measured experiment. The old fixed-window
proof certifies the stated one- and two-axis native preparations; it
does not claim the two-axis general independent propagator limit.

## Reproduction

Run `python verify.py` at the repository root with the pinned Lean toolchain.
The audit builds every local proof module and rejects any declaration using
axioms outside Lean's standard foundations. See [the proof plan](STAGES.md)
for the exact dependency pins, framework hashes, and scope.

## References

- I. G. da Paz et al., [Experimental proposal for measuring the Gouy phase of matter waves](https://doi.org/10.1088/1367-2630/13/12/125005).
- [LeanAiryDerivation](https://github.com/gpartin/LeanAiryDerivation) for the native chart and uniform phase estimate.
- [LeanMoshinskyDerivation](https://github.com/gpartin/LeanMoshinskyDerivation) for the principal-branch Gaussian transform.

## Research preprint

- [Published preprint v1.1](https://doi.org/10.5281/zenodo.25884137) and [historical v1.0](https://doi.org/10.5281/zenodo.25767539) and [concept DOI](https://doi.org/10.5281/zenodo.25767538).
- [Manuscript archive](paper/README.md) and [exact owner-verified source](https://github.com/gpartin/LeanGouyDerivation/tree/51259ccc5caf09e91c60e84f6ff1cda6b4120af1).
- The immutable v1.0 preprint predates the independent TauCeti extension and LeanPool #1815 acceptance. It reports its precise owner-verified mathematical snapshot, not the subsequently strengthened independent-library theorem, journal peer review or experimental confirmation. The later version 1.1 now documents the accepted independent Gaussian bridge, with its scoped one-axis result, and preserves the historical preprint files and DOI.
