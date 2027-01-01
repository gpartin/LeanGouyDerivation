# Proof plan

The finish line is a Gouy phase for the carrier-normalized amplitude at the
central site of one normalizable free C19 packet. The discrete layer evolves
by the exact centered transverse update derived from C19Core. The readout is
the complex ratio to the same packet's initial central amplitude, referenced
to the zero-momentum root of that update. The continuum comparison is Gaussian
diffraction in one resolved direction. This is an analytical lattice-scale
readout, with no physical clock or length calibration claimed.

1. Evaluate the full Gaussian reference and prove its phase and nonzero
   amplitude. Use `Moshinsky.spectralKernel_eq_gaussian` at the conjugate
   time sign, with the native sign fixed independently by Airy.
2. Define one continuous anisotropic Gaussian spectrum on the Brillouin torus
   and import `Ehrenfest.packet_recurrence` and `C19Airy.chart_packet`.
   Prove the same initial spectrum has a strictly positive on-axis amplitude.
3. Use `C19Airy.native_parabolic_root` to control the accumulated discrepancy
   of the exact/native and quadratic root powers at integer ticks. In a scaled
   chart, keep the axial spreading time fixed while the two transverse
   directions spread by a vanishing amount. Certify the amplitude, phase and
   finite-tick error separately.
4. Audit every declaration and inspect the downstream dependencies and rules
   before preparing a LeanPool port.

## Providers and boundaries

- C19Core `c4cc12f3c6b4e99cc7c6a2ce7bc9d0134d7729b7` is unchanged.
- Ehrenfest `049346ea26f5c6586df445a10e1ab30d898239d9` provides the exact
  free transverse recurrence in the infinite native lattice.
- Airy `fc6ebb883a2912835c0bf1161ee4070dd4468fab` provides the chart and
  the root estimate on a bounded low-momentum band. Its cubic preparation
  and peak certificate are for a different observable.
- Moshinsky `7377f0b6339c162465942cb3a3fd36e4ec5dd297` supplies the Gaussian
  integral with a principal-branch convention. Its shutter state and Fresnel
  intensity do not supply a native packet phase.
- The missing implication is that the complex readout of the same Gaussian
  preparation inherits a resolved carrier-relative phase at actual C19 ticks.

Framework SHA-256
`57b5efb0c7a2121d3c7c0f8bdf1db5f8d5d82b0e47b166c90dded42c4a61cb33`.
Lock SHA-256
`aa0c54a4adb7a4cc34732a7f4ed6f0c84dc24c1792cdfc629b66cb1da963bc76`.

## Claim boundary

Use the action-derived free transverse tangent sector. A port requires a
compiled native-to-readout result, a nonzero phase reference, and an explicit
certified interpretation of error. Neither fitting a phase to simulation data
nor redefining the native time phase supplies a proof.

## Verified statements

The source contains the exact packet update, positive initial central
amplitude, native one-axis Gouy limit and principal-angle convergence,
finite-tick nonvanishing and accuracy, and the finite error bound with
separate numerator and denominator controls. The real Fourier-chart
Jacobian cancels in the measured ratio. At each resolution the same Gaussian
preparation supplies the initial signal and the later readout.

## Strengthening the finite readout

Reuse the published Gouy source at `7c2b85573d86afb807fa2ea672f6f03984ca8e44`.
The existing `finite_readout_error` leaves a Gaussian-tail integral in its
bound. Prove a relative analytic tail estimate and a quantitative principal
argument estimate. Use those to certify one explicit calibration tick in the
unchanged free sector. Next, replace the matched-time parametrization of the
individual step by one fixed native step and variable integer ticks, and
bound the entire window. Finally, use a separable profile with two equally
resolved axes and one narrower transverse momentum distribution to derive
the product phase and an exact-tick approximation from the same recurrence.
The Airy, Moshinsky and C19Core pins above remain the source authorities.
The finish line is a certified phase and amplitude with no simulated
trajectory, and the two-axis reference must use the same coupled C19
dispersion in the native readout.


## Independent Gaussian reference

Use the exact TauCeti Gaussian theorem at
`8da081f38942c3b2b4930ac863f772106d6ef9d8` in Lean 4.37.0, Mathlib
`b19a33db3379b26e9dd8e640ee93c4f0548fca0a`. The native free-wave center
limit is compared to the actual Schrödinger evolution of a positive-width
Schwartz Gaussian on the real line, with unique continuous representative.
At the matched dimensionless time `4*c*T`, the ratio cancels its initial
center. Principal angle and nonzero finite-tick witnesses use that same
representative. No arbitrary Lp point evaluation, physical beam identity,
or general propagator convergence is inferred.


## Accepted downstream parity (January 1, 2027 UTC)

[LeanPool #1815](https://github.com/LeanPool/lean-pool/pull/1815) merged
as `07fe0e3ebed7c955ab7b8c6a91bfcee98bce5293` from the submitted
signed head `f316f96b798a2b2b5fa881b8d18e4d94aa885d11`. Every one of the
19 accepted content blobs equals the reviewed submission; no maintainer
cleanup beyond the submitted code occurred. The accepted card cites the
immutable owner proof `c3575d0d4851de013b227e7c23e6bcc2e58c912f`.
The port was checked with 9,806 build jobs, a matched challenge/solution
pair, 343 declarations and strict repository static/style checks.

Owner parity aligns only general proof compatibility: current
`Complex.arg_ofReal_mul` and `Real.exp_natCast_mul` names, explicit
`Complex.sub_re`/`Complex.sub_im` comparisons, explicit case-split tactics,
and a default-budget Gaussian representative proof. This changes no
declaration statement, native action, parameter or dependency. The
published v1.0 DOI `10.5281/zenodo.25767539` (concept
`10.5281/zenodo.25767538`) remains the immutable earlier fixed-window
manuscript; it predates the independent propagator endpoint.
