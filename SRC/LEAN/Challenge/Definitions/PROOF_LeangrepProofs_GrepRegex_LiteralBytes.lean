import Challenge.Definitions.CODE_Leangrep_RegexSyntax_Hir_Literal

-- copied from "PROOF/LeangrepProofs/GrepRegex/LiteralBytes.lean:27-29"
section
namespace Leangrep
namespace GrepRegex
open Leangrep.RegexSyntax Leangrep.RegexSyntax.Hir
-- (open dropped: names nothing in the Challenge)
open Leangrep.RegexSyntax.Hir.Literal (Seq )
/-- Every byte of every literal of `l` satisfies `P`. -/
def LitsP (P : UInt8 → Prop) (l : Array Hir.Literal.Literal) : Prop :=
  ∀ x ∈ l.toList, ∀ b ∈ x.bytes.data.toList, P b
end GrepRegex
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/GrepRegex/LiteralBytes.lean:31-32"
section
namespace Leangrep
namespace GrepRegex
open Leangrep.RegexSyntax Leangrep.RegexSyntax.Hir
-- (open dropped: names nothing in the Challenge)
open Leangrep.RegexSyntax.Hir.Literal (Seq )
/-- Every byte of every literal of the (finite) sequence satisfies `P`. -/
def SeqP (P : UInt8 → Prop) (s : Seq) : Prop := ∀ l, s.literals = some l → LitsP P l
end GrepRegex
end Leangrep
end
