# LeanPool handoff

Suggested project title is **Gouy phase of a freely diffracting Gaussian wave packet**.
The owner project operates in the action-derived free transverse sector. The
phase readout comes from the central complex amplitude of the exact native
packet, referenced to its zero-momentum mode and its initial central value.

The proposed challenges are the native convergence theorem, the principal
phase theorem, and the finite-tick nonvanishing and accuracy theorem. Include
the finite-tick amplitude error estimates. Preserve the distinction between
a sufficient resolution and a numerically identified earliest tick.

## Downstream prerequisites

- `LeanPool.C19Airy.RootApprox` and `LeanPool.C19Airy.Preparation` from
  [Airy PR 1768](https://github.com/LeanPool/lean-pool/pull/1768).
- `LeanPool.C19Moshinsky.Fresnel` from the prepared Moshinsky port.
- The already accepted `LeanPool.C19Ehrenfest` packet recurrence.
- Both new imports must exist on official LeanPool main before the proposed
  independent Gouy PR can pass its exact-base build.

Map the owner modules to `LeanPool.C19Gouy`. Replace only import paths and
adapt declaration style to LeanPool's module rules. Use the original
mathematical statements in the paired challenge and implementation files.
Cite the exact owner commit and the primary matter-wave Gouy reference.
Preserve the MIT notice, generate the project index, then run all the
C19Workspace LeanPool precheck gates against fresh official main.
