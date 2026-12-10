import Challenge.Definitions.CODE_Leangrep_RegexSyntax_Hir_Literal
import Challenge.Definitions.PROOF_LeangrepProofs_GrepRegex_LiteralBytes

-- statement from "PROOF/LeangrepProofs/GrepRegex/LiteralBytes.lean:327-345"
section
namespace Leangrep
namespace GrepRegex
open Leangrep.RegexSyntax Leangrep.RegexSyntax.Hir
-- (open dropped: names nothing in the Challenge)
open Leangrep.RegexSyntax.Hir.Literal (Seq )
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem SeqP.push {P : UInt8 → Prop} {s : Seq} (h : SeqP P s) (lit : Hir.Literal.Literal)
    (hl : ∀ b ∈ lit.bytes.data.toList, P b) : SeqP P (s.push lit) := sorry
end GrepRegex
end Leangrep
end
