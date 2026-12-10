import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Nfa_Thompson_Compiler
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Nfa_Thompson_Map
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Primitives
import Challenge.Definitions.CODE_Leangrep_RegexSyntax_Utf8

-- statement from "PROOF/LeangrepProofs/RegexAutomata/Nfa/Thompson/Compiler.lean:3817-3818"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open Leangrep.RegexSyntax Leangrep.RegexSyntax.Hir
open Leangrep.RegexAutomata.Util.Look (LookMatcher)
section
open Compiler Compiler.Utf8Compiler
/-- Opening a new branch with `addSuffix` in the UTF-8 compiler leaves its cache of compiled nodes (`compiled`) unchanged. -/
theorem Utf8Compiler.addSuffix_compiled (u : Utf8Compiler) (r : Subarray Utf8.Utf8Range) :
    (u.addSuffix r).compiled = u.compiled := sorry
end
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexAutomata/Nfa/Thompson/Compiler.lean:3814-3815"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open Leangrep.RegexSyntax Leangrep.RegexSyntax.Hir
open Leangrep.RegexAutomata.Util.Look (LookMatcher)
section
open Compiler Compiler.Utf8Compiler
/-- Opening a new branch with `addSuffix` in the UTF-8 compiler leaves its target state (where every sequence ends) unchanged. -/
theorem Utf8Compiler.addSuffix_target (u : Utf8Compiler) (r : Subarray Utf8.Utf8Range) :
    (u.addSuffix r).target = u.target := sorry
end
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexAutomata/Nfa/Thompson/Compiler.lean:3127-3128"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open Leangrep.RegexSyntax Leangrep.RegexSyntax.Hir
open Leangrep.RegexAutomata.Util.Look (LookMatcher)
section
open Compiler Compiler.Utf8Compiler
/-- `topLastFreeze n` only points the last transition of the top uncompiled node of the UTF-8 compiler to state `n`; the rest of the uncompiled stack is unchanged. -/
theorem Utf8Compiler.topLastFreeze_uncompiled (u : Utf8Compiler) (n : StateID) :
    (u.topLastFreeze n).uncompiled = u.uncompiled.modify (u.uncompiled.size - 1) (·.setLastTransition n) := sorry
end
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end
