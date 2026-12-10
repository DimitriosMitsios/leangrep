import Challenge.Definitions.CODE_Leangrep_RegexSyntax_Hir_Literal

-- copied from "PROOF/LeangrepProofs/RegexSyntax/Hir/Literal.lean:62-65"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
-- (open dropped: names nothing in the Challenge)
open Leangrep.RegexSyntax.Hir.Literal (Seq )
/-- What a finite literal sequence says of a set of matches `M` (start, bytes): each match begins with
one of the literals, and with an exact one only if that literal is the whole match. -/
def Covers (lits : Array Hir.Literal.Literal) (M : Nat → List UInt8 → Prop) : Prop :=
  ∀ s w, M s w → ∃ lit ∈ lits.toList, lit.bytes.data.toList <+: w ∧ (lit.exact → lit.bytes.data.toList = w)
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/RegexSyntax/Hir/Literal.lean:71-73"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
-- (open dropped: names nothing in the Challenge)
open Leangrep.RegexSyntax.Hir.Literal (Seq )
/-- Every exact literal's bytes satisfy `P` (P20.11: "an occurrence of it is a match"). -/
def ExactIs (lits : Array Hir.Literal.Literal) (P : List UInt8 → Prop) : Prop :=
  ∀ lit ∈ lits.toList, lit.exact = true → P lit.bytes.data.toList
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/RegexSyntax/Hir/Literal.lean:97-98"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
-- (open dropped: names nothing in the Challenge)
open Leangrep.RegexSyntax.Hir.Literal (Seq )
def SeqCovers (s : Seq) (M : Nat → List UInt8 → Prop) : Prop :=
  ∀ l, s.literals = some l → Covers l M
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/RegexSyntax/Hir/Literal.lean:103-104"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
-- (open dropped: names nothing in the Challenge)
open Leangrep.RegexSyntax.Hir.Literal (Seq )
def SeqExactIs (s : Seq) (P : List UInt8 → Prop) : Prop :=
  ∀ l, s.literals = some l → ExactIs l P
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/RegexSyntax/Hir/Literal.lean:1497-1498"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
-- (open dropped: names nothing in the Challenge)
open Leangrep.RegexSyntax.Hir.Literal (Seq )
/-- The bytes of the haystack from `s` to `e`. -/
def spanBytes (hay : ByteArray) (s e : Nat) : List UInt8 := (hay.data.toList.drop s).take (e - s)
end Hir
end RegexSyntax
end Leangrep
end
