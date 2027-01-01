# LeanGrossPitaevskiiDerivation

This project derives a density-dependent phase frequency from the exact C19
V3.7 action and tests the standard scalar Gross–Pitaevskii equation against
the previously proved Bogoliubov dispersion on the same occupied family.

## Results

- The exact centered frequency varies with native matter occupancy as
  `dω/dρ = (1 − 1/w)/W`. Here `w` is the bare regulator well slope and
  `W` is read from the carrier's one-step phase. The regulator follows its
  action-derived balance throughout this family of exact histories. The
  slope is zero at the restoring threshold. The density coupling, which
  is the local derivative of the carrier frequency, has a strictly positive
  derivative there.
- In the resolved near-threshold limit, the live phase row fixes the
  axis gradient coefficient `α`. The live radial row gives a strictly
  larger coefficient `β`. The reduced rows retain both responses from
  the original four-coordinate linearization.
- With the independently derived density coupling `g` and threshold
  occupation `ρ₀`, the standard scalar model predicts
  `Ω² = 2αρ₀g ξ² + α² ξ⁴`. The native limit gives
  `Ω² = 2αρ₀g ξ² + αβ ξ⁴`. The sound coefficient agrees exactly.
  The scalar quartic coefficient is strictly smaller at every nonzero
  resolved axis wave number. The disagreement persists on sufficiently
  fine lattices for each fixed positive resolved wave number.

Approximate values in the dimensionless ruler and slow clock are
`α = 0.19832546`, `β = 0.22930013`, and
`g = 0.0008071594`. The native quartic coefficient is `0.04547605`.
The scalar prediction is `0.03933299`.

The comparison is for the prepared occupied family, its tested matter
density and phase, and the joint near-threshold scaling. The two-gradient
result is a linear effective law. A nonlinear continuum convergence
theorem and a physical calibration are open.

- [Exact density and phase](LeanGrossPitaevskiiDerivation/FrequencyShift.lean)
- [Exact reduction of the live regulator rows](LeanGrossPitaevskiiDerivation/LiveResponse.lean)
- [Dispersion comparison](LeanGrossPitaevskiiDerivation/Comparison.lean)
- [Derivation plan and red-team findings](DERIVATION.md)

Run `python verify.py` to build the project and audit the main theorems.
Within C19Workspace, use the shared cache preflight and pass
`--packages=.lake/package-overrides.json` to the verifier.

Published preprint v1.0: [DOI 10.5281/zenodo.25856777](https://doi.org/10.5281/zenodo.25856777). See [paper archive and exact proof provenance](paper/README.md).

## Accepted downstream formalization

- [LeanPool #1814](https://github.com/LeanPool/lean-pool/pull/1814), merged January 1, 2027 (UTC).
- [Immutable accepted source](https://github.com/LeanPool/lean-pool/tree/7d8657defadd309aec9be5ef4c5b75731d47cc2e/LeanPool/C19GrossPitaevskii) and [owner proof at submission](https://github.com/gpartin/LeanGrossPitaevskiiDerivation/tree/33524ff89b73a29a612d34523403aa634bd8b79f).
- `density_frequency_locally_derivative` establishes that the named coupling is the local derivative of the actual density-dependent carrier frequency. `density_frequency_curvature` differentiates that coupling at threshold, and `threshold_frequency_curvature_pos` gives its positivity. The second-derivative description in the historical manuscript is the mathematical consequence of these three facts, not the literal statement of `density_frequency_curvature` alone.
- The accepted result is a prepared scalar closure obstruction and two-gradient linear comparison, not a general nonlinear Gross-Pitaevskii limit, universal no-go theorem, physical calibration, physics journal peer review or empirical validation. The verified published DOI and original manuscript files remain unchanged.
