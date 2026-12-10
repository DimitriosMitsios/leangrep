-- copied from "SPEC/LeangrepSpec/Defs/RegexSyntax/Hir.lean:14-16"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
-- (open dropped: names nothing in the Challenge)
/-- The bytes `w` stand in `hay` from offset `s` on (all of them: a short haystack fails). -/
def BytesAt (hay : ByteArray) (s : Nat) (w : List UInt8) : Prop :=
  (hay.data.toList.drop s).take w.length = w
end Hir
end RegexSyntax
end Leangrep
end
