import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Nfa_Thompson_Builder
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Nfa_Thompson_LiteralTrie
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Primitives
import Challenge.Definitions.PROOF_LeangrepProofs_RegexAutomata_Nfa_Thompson_Builder

-- statement from "PROOF/LeangrepProofs/RegexAutomata/Nfa/Thompson/Builder.lean:3403-3404"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open Leangrep.RegexSyntax Leangrep.RegexSyntax.Hir
open Leangrep.RegexAutomata.Util.Look (LookMatcher)
namespace Builder
/-- A restatement of `GotoEndsIn`: the chains of pass-through (`goto`) states of the Thompson NFA builder that start in the range `lo` to `hi` end inside the range or leave it exactly when every state in that range satisfies `GotoReach`. -/
theorem GotoEndsIn_iff {W : Array Builder.State} {lo hi : Nat} :
    GotoEndsIn W lo hi ↔ ∀ x, InRange lo hi x → GotoReach W lo hi x := sorry
end Builder
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexAutomata/Nfa/Thompson/Builder.lean:1847-1851"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open Leangrep.RegexSyntax Leangrep.RegexSyntax.Hir
open Leangrep.RegexAutomata.Util.Look (LookMatcher)
namespace Builder
/-- Paths through pass-through (`goto`) states of the Thompson NFA builder compose: a path from `x` to `y` followed by a path from `y` to `z` is a path from `x` to `z`. -/
theorem GotoPath.trans {S : Array Builder.State} {x y z : StateID} (h1 : GotoPath S x y)
    (h2 : GotoPath S y z) : GotoPath S x z := sorry
end Builder
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexAutomata/Nfa/Thompson/Builder.lean:3129-3129"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open Leangrep.RegexSyntax Leangrep.RegexSyntax.Hir
open Leangrep.RegexAutomata.Util.Look (LookMatcher)
namespace Builder
/-- The relation `Builder.Pre` (a compiler run keeps the pattern ID and the start patterns and adds no new match state) is reflexive and transitive. -/
theorem RT_Pre : RT Pre := sorry
end Builder
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexAutomata/Nfa/Thompson/Builder.lean:3674-3679"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open Leangrep.RegexSyntax Leangrep.RegexSyntax.Hir
open Leangrep.RegexAutomata.Util.Look (LookMatcher)
namespace Builder
/-- If a compiled fragment's states satisfy `Skel` (the fragment's structural invariant), then after its end state is patched to any target `t`, every edge from its new states stays among those states or goes to `t`; so `GCl` holds for any state `E`. -/
theorem Skel.gcl {s s' : Builder} {r : ThompsonRef} (h : Skel s s' r) (E : StateID) :
    GCl E s'.states r s.states.size s'.states.size := sorry
end Builder
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexAutomata/Nfa/Thompson/Builder.lean:3639-3640"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open Leangrep.RegexSyntax Leangrep.RegexSyntax.Hir
open Leangrep.RegexAutomata.Util.Look (LookMatcher)
namespace Builder
/-- Appending a state to the NFA builder's state array keeps a union state with `k` alternates at an existing index `u` unchanged. -/
theorem UnionN.push_lt {W : Array Builder.State} {u k : Nat} (h : UnionN W u k) (hu : u < W.size)
    (x : Builder.State) : UnionN (W.push x) u k := sorry
end Builder
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end
