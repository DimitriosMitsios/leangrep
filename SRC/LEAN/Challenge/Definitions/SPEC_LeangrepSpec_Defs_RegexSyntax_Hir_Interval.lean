import Challenge.Definitions.CODE_Leangrep_RegexSyntax_Hir

-- copied from "SPEC/LeangrepSpec/Defs/RegexSyntax/Hir/Interval.lean:9-9"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
def MemB (rs : Array ClassBytesRange) (x : UInt8) : Prop := ∃ r, r ∈ rs.toList ∧ r.start ≤ x ∧ x ≤ r.end
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "SPEC/LeangrepSpec/Defs/RegexSyntax/Hir/Interval.lean:14-14"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
def MemU (rs : Array ClassUnicodeRange) (x : Char) : Prop := ∃ r, r ∈ rs.toList ∧ r.start ≤ x ∧ x ≤ r.end
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "SPEC/LeangrepSpec/Defs/RegexSyntax/Hir/Interval.lean:19-20"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
/-- Every range has its bounds in order. `ClassBytesRange.new` gives this; a structure literal need not. -/
def ValidB (rs : Array ClassBytesRange) : Prop := ∀ r, r ∈ rs.toList → r.start ≤ r.end
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "SPEC/LeangrepSpec/Defs/RegexSyntax/Hir/Interval.lean:25-27"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
/-- Rust's canonical form: sorted, disjoint, and no two ranges adjacent. -/
def CanonB (rs : Array ClassBytesRange) : Prop :=
  ValidB rs ∧ ∀ k, k + 1 < rs.size → rs[k]!.end.toNat + 1 < rs[k + 1]!.start.toNat
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "SPEC/LeangrepSpec/Defs/RegexSyntax/Hir/Interval.lean:32-32"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
def ValidU (rs : Array ClassUnicodeRange) : Prop := ∀ r, r ∈ rs.toList → r.start ≤ r.end
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "SPEC/LeangrepSpec/Defs/RegexSyntax/Hir/Interval.lean:37-40"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
/-- Canonical as Rust means it: not adjacent as `u32`s. `..D7FF` and `E000..` are adjacent scalar
values but not adjacent `u32`s, so they stay two ranges. -/
def CanonU (rs : Array ClassUnicodeRange) : Prop :=
  ValidU rs ∧ ∀ k, k + 1 < rs.size → rs[k]!.end.toNat + 1 < rs[k + 1]!.start.toNat
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "SPEC/LeangrepSpec/Defs/RegexSyntax/Hir/Interval.lean:45-47"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
/-- A range ending at U+D7FF directly followed by one starting at U+E000. -/
def GapPair (rs : Array ClassUnicodeRange) : Prop :=
  ∃ k, k + 1 < rs.size ∧ rs[k]!.end.toNat = 0xD7FF ∧ rs[k + 1]!.start.toNat = 0xE000
end Hir
end RegexSyntax
end Leangrep
end
