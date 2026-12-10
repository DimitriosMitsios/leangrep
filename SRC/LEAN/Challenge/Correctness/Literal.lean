import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Meta_Strategy
import Challenge.Definitions.CODE_Leangrep_RegexSyntax_Hir
import Challenge.Definitions.CODE_Leangrep_RegexSyntax_Hir_Literal
import Challenge.Definitions.PROOF_LeangrepProofs_RegexSyntax_Hir_Literal
import Challenge.Definitions.SPEC_LeangrepSpec_Defs_RegexAutomata_Meta_Literal
import Challenge.Definitions.SPEC_LeangrepSpec_Defs_RegexSyntax_Hir

-- statement from "PROOF/LeangrepProofs/RegexAutomata/Meta/Literal.lean:109-157"
section
namespace Leangrep
namespace RegexAutomata
namespace Meta
open Leangrep.RegexSyntax Leangrep.RegexAutomata
/-- If `alternationLiterals` succeeds, there was exactly one pattern, it is an alternation of at least 3,000 alternates, the result has one literal per alternate, and the literal at each index is exactly the bytes that alternate denotes (a literal or a concatenation of literals). -/
theorem alternationLiterals_spec (info : RegexInfo) (hirs : Array Hir) (lits : Array ByteArray)
    (h : alternationLiterals info hirs = some lits) :
    ∃ (hir : Hir) (alts : Array Hir), hirs = #[hir] ∧ hir.kind = .alternation alts ∧
      lits.size = alts.size ∧ 3000 ≤ alts.size ∧
      ∀ (i : Nat) (hi : i < alts.size) (hl : i < lits.size), AltDenotes alts[i] lits[i].toList := sorry
end Meta
end RegexAutomata
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexSyntax/Hir/Literal.lean:1525-1529"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
-- (open dropped: names nothing in the Challenge)
open Leangrep.RegexSyntax.Hir.Literal (Seq )
/-- For `s ≤ e ≤ max s hay.size`, the bytes of the haystack from `s` to `e` (`spanBytes hay s e`) do stand in the haystack starting at offset `s`. -/
theorem bytesAt_spanBytes {hay : ByteArray} {s e : Nat} (h1 : s ≤ e) (h2 : e ≤ max s hay.size) :
    BytesAt hay s (spanBytes hay s e) := sorry
end Hir
end RegexSyntax
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexSyntax/Hir/Literal.lean:1437-1454"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
-- (open dropped: names nothing in the Challenge)
open Leangrep.RegexSyntax.Hir.Literal (Seq )
section
open Leangrep.RegexSyntax.Hir.Literal
/-- Pushing a literal onto a literal sequence keeps coverage: if the sequence covers the matches `M0` and the literal alone covers `M1`, the result covers every match in `M0` or `M1` (each such match begins with one of its literals, and equals it when that literal is exact). -/
theorem push_covers {s : Seq} {lit : Hir.Literal.Literal} {M M0 M1 : Nat → List UInt8 → Prop}
    (h0 : SeqCovers s M0) (h1 : Covers #[lit] M1) (hM : ∀ st w, M st w → M0 st w ∨ M1 st w) :
    SeqCovers (s.push lit) M := sorry
end
end Hir
end RegexSyntax
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexSyntax/Hir/Literal.lean:1460-1475"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
-- (open dropped: names nothing in the Challenge)
open Leangrep.RegexSyntax.Hir.Literal (Seq )
section
open Leangrep.RegexSyntax.Hir.Literal
/-- If every exact literal of a sequence satisfies `P`, and the pushed literal satisfies `P` when it is exact, then every exact literal of the sequence after the push satisfies `P`. -/
theorem push_exactIs {s : Seq} {lit : Hir.Literal.Literal} {P : List UInt8 → Prop}
    (h0 : SeqExactIs s P) (hl : lit.exact = true → P lit.bytes.data.toList) :
    SeqExactIs (s.push lit) P := sorry
end
end Hir
end RegexSyntax
end Leangrep
end
