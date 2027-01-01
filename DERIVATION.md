# Gross–Pitaevskii test for the occupied V3.7 lattice

## Proof discovery and scope

The exact action and centered update come from C19Core at
`c4cc12f3c6b4e99cc7c6a2ce7bc9d0134d7729b7`. The v40.5 framework and lock
SHA-256 values are `57b5efb0c7a2121d3c7c0f8bdf1db5f8d5d82b0e47b166c90dded42c4a61cb33`
and `aa0c54a4adb7a4cc34732a7f4ed6f0c84dc24c1792cdfc629b66cb1da963bc76`.

- LeanJeansDerivation at `2e951cf3c679f26bfd233023913093be4ff5c7f7`
  supplies `exact_history`, `carrier_re`, `carrier_im_sq`, and the original
  polarized live radial and phase rows. Use its general occupied orbit
  and exact derivative equations. Its selected dilute Jeans limit has
  less occupation and a different balance from this threshold.
- LeanBogoliubovDerivation at `49bc04b5bfc5b7b417d068f0439aea312151efdf`
  supplies `critical_density_unique`, `critical_acoustic_exact`,
  `critical_acoustic_zero`, and `bogoliubov_live_limit`. Use its exact
  lattice mode and refinement for the comparison, without using the
  measured dispersion coefficients as inputs to the candidate.
- LeanSchrodingerPoissonDerivation and LeanMadelungDerivation provide a
  different slow-time limit with spatially nonlocal regulator response.
  The local cubic response and the equality of the amplitude and phase
  gradient weights must be tested within the present occupied scaling.
- Initial discovery and a refreshed public C19 search were run before
  proof implementation. The mixed-frequency current obstruction in
  LeanDiracDerivation at `6658231bc769bf31956f6f0f41c3eba37e3aa76e`
  limits arbitrary charge identification. This project uses the onsite
  matter density and principal phase of the occupied orbit.

## Stages and red-team criteria

1. Invert the exact homogeneous occupation balance and read the actual
   principal centered carrier phase. Prove its density derivative, sign,
   and scaling as the homogeneous restoring determinant vanishes.
2. Eliminate the two live regulator components from the native linearized
   equations. Derive the phase stiffness, the separate amplitude stiffness,
   and the coefficient of the time coupling. Compare the reduced rows
   against the original equations, including at zero spatial rate and
   with the restoring term retained.
3. Linearize the standard scalar Gross–Pitaevskii interaction with the
   independently derived density slope and the phase stiffness. Test
   the resulting dispersion coefficient by coefficient on the same slow
   clock and resolved axis ruler. Record a mismatch as a no-go for this
   readout and class of equations if the exact action requires it.
4. Audit the owner build and the hypotheses of each claim. Prepare an
   independent LeanPool port with the necessary upstream dependencies.

The lattice stores the two complex triplets. The dimensionless orbit
readout uses onsite matter density and the actual one-step phase of the
matter carrier. The slow comparison uses the resolved spatial pitch and
time normalization of the Bogoliubov proof. A physical calibration and a
nonlinear continuum convergence theorem are separate questions.

The comparison uses the standard uniform Gross–Pitaevskii linearization
presented in [Castin, section 7](https://www.phys.ens.fr/sites/default/files/2024-02/Y_Castin_Houches_1999.pdf#page=74).

## Findings

Let `b = |χ|²`, `ρ = |Ψ|²`, and `h` be the native time step.
The regulator balance gives `ρ = 3(361 − b)⁵ / 19⁸`. The actual
positive carrier phase satisfies `cos(hω) = 1 − h²(ρ + b)/2`.
With `w = 15(361 − b)⁴ / 19⁸` and
`W = 2 sin(hω)/h`, differentiation gives
`dω/dρ = (1 − 1/w)/W`. The regulator is stationary on each uniform
orbit because its own force vanishes. It is freely evolved and responds
in the spatially varying equations.

The sound coefficient is exactly `2αρ₀g`. Here `α` is fixed by the
phase row, `ρ₀` is the threshold occupation, and `g` is the
independently derived density slope divided by the threshold detuning
in the slow scaling. The native quartic coefficient is `αβ`, where
`β` is fixed by the radial row. Gross–Pitaevskii uses a common
Laplacian coefficient and therefore predicts `α²`. The strict inequality
`β > α` follows from the squared difference in the radial and angular
regulator adjustments to the native gradient energy.

## Red-team findings

- The occupation is an invertible local parameter of the homogeneous
  branch. The proof uses exact two-field histories for the nearby
  occupations and the principal phase of their actual discrete carriers.
  The coupling is locally the frequency derivative; its derivative at
  the threshold is positive. Together these facts give positive
  frequency curvature, and Lean excludes an affine frequency law in
  a neighborhood of that state.
- Solving the two live regulator rows is reversible wherever their
  diagonal coefficients are nonzero. The periodic eigenmodes used in the
  earlier Bogoliubov proof satisfy those conditions on sufficiently fine
  boxes. The elimination leaves the centered time coupling intact.
- The cubic coefficient comes from the density derivative. The scalar
  spatial coefficient comes from the live phase row. Their fit to the
  sound term is a theorem. Fitting both spectral terms instead would
  increase the phase gradient and lower the density response relative to
  the independent readouts.
- The comparison is for each fixed positive resolved axis wave number.
  It gives a two-gradient linear response and a specific obstruction to
  a standard scalar Gross–Pitaevskii closure in this regime. Other
  backgrounds, changes of effective variables, and general nonlinear
  limits require their own derivations.

A high-precision spot check solved the unscaled native determinant at
resolved axis wave numbers 0.75, 1.5 and 3 for box sides 129, 513 and
2049. In each case the native squared frequency exceeded the scalar
prediction. The theorem proves the asymptotic sign independently.

## Downstream acceptance and exact curvature statement

LeanPool #1814 merged at `7d8657defadd309aec9be5ef4c5b75731d47cc2e` on January 1, 2027 UTC. The maintainer clarified the theorem wording and the Castin continuum comparison citation (Section 6.2.1, equation 261); no owner theorem statements, proof expressions or native dynamics changed. In `ThresholdCurvature.lean`, `density_frequency_curvature` is `HasDerivAt densityCoupling thresholdFrequencyCurvature (occupation (criticalDensity 0))`. The earlier `density_frequency_locally_derivative` proves that the coupling is locally the derivative of `densityFrequency`; the positive curvature theorem additionally supplies positivity. At threshold these combine mathematically into the second-derivative interpretation. The accepted card correctly describes the literal coupling derivative and the paper's historical statement is read using this local derivative identity. The published paper and exact original proof pin remain immutable.
