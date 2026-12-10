import Challenge.Definitions.CODE_Leangrep_Globset_Api
import Challenge.Definitions.CODE_Leangrep_Globset_Glob
import Challenge.Definitions.SPEC_LeangrepSpec_Defs_Globset_Glob

-- copied from "SPEC/LeangrepSpec/SPECS_FOR_HUMANS/Correctness/Globs.lean:52-59"
section
namespace Leangrep
namespace Globset
/--PRIMARY SPEC
leangrep's executable description of what a glob pattern (as in *.rs) matches agrees exactly with
the mathematical definition the other proofs use, for every glob without {a,b} alternatives.
-/
def _root_.LeangrepSpec.runnable_glob_semantics_agrees : Prop :=
  ∀ (o : GlobOptions) (ts : List Token) (h : ∀ t, t ∈ ts → ∀ alts, t ≠ .alternates alts)
      (w : List UInt8),
    matchesB o ts w = true ↔ Matches o ts w
end Globset
end Leangrep
end
