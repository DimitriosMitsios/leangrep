import Challenge.Definitions.CODE_Leangrep_RegexSyntax_Hir
import Challenge.Definitions.CODE_Leangrep_RegexSyntax_Hir_Interval
import Challenge.Definitions.SPEC_LeangrepSpec_Defs_RegexSyntax_Hir_Interval

-- statement from "PROOF/LeangrepProofs/RegexSyntax/Hir/Interval.lean:237-237"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
/-- For byte ranges in regex character classes, a byte's numeric value used for comparisons (`Bound.asU32`) is just the byte widened to a 32-bit number. -/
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
/-- For Unicode ranges in regex character classes, a character's numeric value used for comparisons (`Bound.asU32`) is its Unicode code point. -/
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
/-- Two byte-range lists of a regex character class, both in canonical form (each range ordered, ranges sorted, disjoint and never adjacent), that contain exactly the same bytes are the same list. So the canonical form of a byte class is unique. -/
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
/-- Two Unicode-range lists of a regex character class, both in canonical form (ranges ordered, sorted, disjoint, not adjacent as numbers), that contain exactly the same characters are the same list, provided neither has a range ending at U+D7FF directly followed by one starting at U+E000 (the surrogate gap). -/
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
/-- The generic lower bound of a byte range (`Interval.lower`) is the range's start byte. -/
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
/-- The generic lower bound of a Unicode range (`Interval.lower`) is the range's start character. -/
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
/-- The largest value of a byte bound, used when complementing byte classes, is 255. -/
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
/-- The smallest value of a byte bound, used when complementing byte classes, is 0. -/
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
/-- The smallest value of a Unicode character bound, used when complementing Unicode classes, is the character U+0000. -/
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
/-- The generic upper bound of a byte range (`Interval.upper`) is the range's end byte. -/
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
/-- The generic upper bound of a Unicode range (`Interval.upper`) is the range's end character. -/
theorem upper_U (r : ClassUnicodeRange) : Interval.upper r = r.end := sorry
end Hir
end RegexSyntax
end Leangrep
end
