import LeanGouyDerivation

open Lean Elab Command

run_cmd do
  let env ← getEnv
  for i in [:env.header.moduleNames.size] do
    let mod := env.header.moduleNames[i]!
    if Name.isPrefixOf `LeanGouyDerivation mod then
      logInfo m!"AUDITED_MODULE {mod}"
      for decl in env.header.moduleData[i]!.constNames do
        let some info := env.find? decl | throwError "Missing declaration {decl}"
        if info.isUnsafe then throwError "Unsafe production declaration {decl}"
        for ax in ← Lean.collectAxioms decl do
          unless ax == ``propext || ax == ``Classical.choice || ax == ``Quot.sound do
            throwError "Unexpected axiom {ax} in {decl}"
  logInfo "C19_GOUY_AUDIT_PASS"


#check Ehrenfest.packet_recurrence
#check C19Airy.native_parabolic_root
#check Moshinsky.spectralKernel_eq_gaussian
#print axioms Gouy.native_gouy_limit
#print axioms Gouy.native_gouy_angle
#print axioms Gouy.finite_tick_eighth_phase
#print axioms Gouy.finite_readout_error

#print axioms Gouy.explicit_one_axis_tick
#print axioms Gouy.certified_window_angle
#print axioms Gouy.explicit_two_axis_tick

#check TauCeti.coeFn_schrodingerPropagator_toLp_gaussian
#print axioms Gouy.tauGaussianProfile_represents
#print axioms Gouy.tauGaussianRepresentative_existsUnique
#print axioms Gouy.native_gouy_to_tauceti_center
#print axioms Gouy.native_gouy_to_tauceti_angle
#print axioms Gouy.native_tauceti_one_spreading_witness
