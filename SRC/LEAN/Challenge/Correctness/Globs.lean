import Challenge.Definitions.SPEC_LeangrepSpec_SECONDARY_SPECS_Globs
import Challenge.Definitions.SPEC_LeangrepSpec_SPECS_FOR_HUMANS_Correctness_Globs

-- statement from "PROOF/LeangrepProofs/Specs/Globs.lean:13-14"
section
namespace LeangrepProofs
/-- When leangrep treats a glob as a plain literal path, the glob matches a path exactly when the path is that literal. -/
theorem glob_literal_strategy : LeangrepSpec.glob_literal_strategy := sorry
end LeangrepProofs
end

-- statement from "PROOF/LeangrepProofs/Specs/Globs.lean:10-11"
section
namespace LeangrepProofs
/-- leangrep's executable description of what a glob pattern (as in *.rs) matches agrees exactly with the mathematical definition the other proofs use, for every glob without {a,b} alternatives. -/
theorem runnable_glob_semantics_agrees : LeangrepSpec.runnable_glob_semantics_agrees := sorry
end LeangrepProofs
end
