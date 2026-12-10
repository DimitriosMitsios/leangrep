import Challenge.Definitions.CODE_Leangrep_RegexSyntax_Hir
import Challenge.Definitions.CODE_Leangrep_RegexSyntax_Hir_Interval
import Challenge.Definitions.SPEC_LeangrepSpec_Defs_RegexSyntax_Hir_Interval

-- statement from "PROOF/LeangrepProofs/RegexSyntax/Hir/Interval.lean:237-237"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem asU32B (b : UInt8) : Bound.asU32 b = b.toUInt32 := sorry
end Hir
end RegexSyntax
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexSyntax/Hir/Interval.lean:580-580"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem asU32U (c : Char) : Bound.asU32 c = c.val := sorry
end Hir
end RegexSyntax
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexSyntax/Hir/Interval.lean:1010-1032"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem canonB_ext (a b : Array ClassBytesRange) (ha : CanonB a) (hb : CanonB b)
    (h : ∀ x, MemB a x ↔ MemB b x) : a = b := sorry
end Hir
end RegexSyntax
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexSyntax/Hir/Interval.lean:1070-1101"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem canonU_ext_of_no_gapPair (a b : Array ClassUnicodeRange) (ha : CanonU a) (hb : CanonU b)
    (hga : ¬ GapPair a) (hgb : ¬ GapPair b) (h : ∀ x, MemU a x ↔ MemU b x) : a = b := sorry
end Hir
end RegexSyntax
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexSyntax/Hir/Interval.lean:229-229"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem lower_B (r : ClassBytesRange) : Interval.lower r = r.start := sorry
end Hir
end RegexSyntax
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexSyntax/Hir/Interval.lean:574-574"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem lower_U (r : ClassUnicodeRange) : Interval.lower r = r.start := sorry
end Hir
end RegexSyntax
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexSyntax/Hir/Interval.lean:234-234"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem maxB : (Bound.maxValue : UInt8) = 255 := sorry
end Hir
end RegexSyntax
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexSyntax/Hir/Interval.lean:233-233"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem minB : (Bound.minValue : UInt8) = 0 := sorry
end Hir
end RegexSyntax
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexSyntax/Hir/Interval.lean:578-578"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem minU : (Bound.minValue : Char) = '\x00' := sorry
end Hir
end RegexSyntax
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexSyntax/Hir/Interval.lean:230-230"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem upper_B (r : ClassBytesRange) : Interval.upper r = r.end := sorry
end Hir
end RegexSyntax
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexSyntax/Hir/Interval.lean:575-575"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem upper_U (r : ClassUnicodeRange) : Interval.upper r = r.end := sorry
end Hir
end RegexSyntax
end Leangrep
end
