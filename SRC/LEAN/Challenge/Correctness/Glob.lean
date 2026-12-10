import Challenge.Definitions.CODE_Leangrep_Globset_Api
import Challenge.Definitions.CODE_Leangrep_Globset_Glob
import Challenge.Definitions.CODE_Leangrep_Globset_Pathutil
import Challenge.Definitions.SPEC_LeangrepSpec_Defs_Globset_Glob

-- statement from "PROOF/LeangrepProofs/Globset/Glob.lean:326-357"
section
namespace Leangrep
namespace Globset
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem literal_spec (g : Glob) (lit : String) (h : g.literal = some lit) (p : ByteArray) :
    GlobMatches g p ↔ p = lit.toUTF8 := sorry
end Globset
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/Globset/Glob.lean:137-255"
section
namespace Leangrep
namespace Globset
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem matchesB_iff (o : GlobOptions) (ts : List Token) (h : ∀ t, t ∈ ts → ∀ alts, t ≠ .alternates alts)
    (w : List UInt8) : matchesB o ts w = true ↔ Matches o ts w := sorry
end Globset
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/Globset/Glob.lean:1032-1053"
section
namespace Leangrep
namespace Globset
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem rfindByteBefore_eq_none (bs : ByteArray) (b : UInt8) (n : Nat) :
    Pathutil.rfindByteBefore bs b n = none ↔ ∀ j, j < n → bs[j]! ≠ b := sorry
end Globset
end Leangrep
end
