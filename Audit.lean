/-
Copyright (c) 2026 G. D. Partin. All rights reserved.
Released under the MIT license as described in the file LICENSE.
Authors: G. D. Partin
-/
module

public import LeanGrossPitaevskiiDerivation

#check C19Core.CoarseGraining.polarized_history_exact
#check C19Jeans.exact_history
#check C19Jeans.modal_rows_of_det
#check C19Bogoliubov.native_critical_mode
#check C19Bogoliubov.bogoliubov_live_limit

#print axioms C19GrossPitaevskii.exact_live_occupied_neighborhood
#print axioms C19GrossPitaevskii.orbit_phase_exact
#print axioms C19GrossPitaevskii.density_frequency_derivative
#print axioms C19GrossPitaevskii.scaled_coupling_limit
#print axioms C19GrossPitaevskii.density_frequency_curvature
#print axioms C19GrossPitaevskii.no_affine_density_frequency_at_threshold
#print axioms C19GrossPitaevskii.native_mode_has_reduced_rows
#print axioms C19GrossPitaevskii.stiffness_split
#print axioms C19GrossPitaevskii.uniform_radial_lift_derivative
#print axioms C19GrossPitaevskii.radial_gradient_energy
#print axioms C19GrossPitaevskii.wave_rows_with_strict_spatial_split
#print axioms C19GrossPitaevskii.cubic_force_linearization
#print axioms C19GrossPitaevskii.sound_matches
#print axioms C19GrossPitaevskii.cubic_underpredicts_at_every_nonzero_wave
#print axioms C19GrossPitaevskii.no_coupling_retune_matches_two_positive_waves
#print axioms C19GrossPitaevskii.spectral_fit_changes_both_observables
#print axioms C19GrossPitaevskii.live_grid_eventually_above_cubic
#print axioms C19GrossPitaevskii.two_gradient_recovers_native
