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
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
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
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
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
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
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
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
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
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem UnionN.push_lt {W : Array Builder.State} {u k : Nat} (h : UnionN W u k) (hu : u < W.size)
    (x : Builder.State) : UnionN (W.push x) u k := sorry
end Builder
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end
