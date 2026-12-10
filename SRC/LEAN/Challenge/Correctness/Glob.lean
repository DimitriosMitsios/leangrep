import Challenge.Definitions.CODE_Leangrep_Globset_Api
import Challenge.Definitions.CODE_Leangrep_Globset_Glob
import Challenge.Definitions.CODE_Leangrep_Globset_Pathutil
import Challenge.Definitions.SPEC_LeangrepSpec_Defs_Globset_Glob

-- statement from "PROOF/LeangrepProofs/Globset/Glob.lean:326-357"
section
namespace Leangrep
namespace Globset
/-- When a glob is recognised as a plain literal (case-sensitive, only literal characters, not empty), the glob matches a path exactly when the path's bytes are that literal's UTF-8 bytes. -/
theorem literal_spec (g : Glob) (lit : String) (h : g.literal = some lit) (p : ByteArray) :
    GlobMatches g p ↔ p = lit.toUTF8 := sorry
end Globset
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/Globset/Glob.lean:137-255"
section
namespace Leangrep
namespace Globset
/-- For a glob with no {a,b} alternatives, leangrep's executable glob matcher `matchesB` accepts a byte string exactly when the mathematical glob semantics `Matches` says the glob matches it, under the same options. -/
theorem matchesB_iff (o : GlobOptions) (ts : List Token) (h : ∀ t, t ∈ ts → ∀ alts, t ≠ .alternates alts)
    (w : List UInt8) : matchesB o ts w = true ↔ Matches o ts w := sorry
end Globset
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/Globset/Glob.lean:1032-1053"
section
namespace Leangrep
namespace Globset
/-- The backward byte search used on paths finds nothing among the first n bytes exactly when none of those n positions holds the byte. -/
theorem rfindByteBefore_eq_none (bs : ByteArray) (b : UInt8) (n : Nat) :
    Pathutil.rfindByteBefore bs b n = none ↔ ∀ j, j < n → bs[j]! ≠ b := sorry
end Globset
end Leangrep
end
