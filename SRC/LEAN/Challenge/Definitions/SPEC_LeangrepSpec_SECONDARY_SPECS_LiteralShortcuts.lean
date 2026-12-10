import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Meta_Strategy
import Challenge.Definitions.CODE_Leangrep_RegexSyntax_Hir
import Challenge.Definitions.SPEC_LeangrepSpec_Defs_RegexAutomata_Meta_Literal

-- copied from "SPEC/LeangrepSpec/SECONDARY_SPECS/LiteralShortcuts.lean:173-183"
section
namespace Leangrep
namespace RegexAutomata
namespace Meta
open Leangrep.RegexSyntax Leangrep.RegexAutomata
/--SECONDARY SPEC
When leangrep decides to search a pattern as a plain list of fixed texts (a single alternation of
3,000 or more literal alternatives), the list it extracts has one text per alternative, in order,
and each text is exactly what its alternative matches.
-/
def _root_.LeangrepSpec.literal_alternation_extracted : Prop :=
  ∀ (info : RegexInfo) (hirs : Array Hir) (lits : Array ByteArray)
      (h : alternationLiterals info hirs = some lits),
    ∃ (hir : Hir) (alts : Array Hir), hirs = #[hir] ∧ hir.kind = .alternation alts ∧
      lits.size = alts.size ∧ 3000 ≤ alts.size ∧
      ∀ (i : Nat) (hi : i < alts.size) (hl : i < lits.size), AltDenotes alts[i] lits[i].toList
end Meta
end RegexAutomata
end Leangrep
end
