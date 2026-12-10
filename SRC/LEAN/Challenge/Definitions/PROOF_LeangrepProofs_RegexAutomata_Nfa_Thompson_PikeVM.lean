import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Primitives
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_SparseSet

-- copied from "PROOF/LeangrepProofs/RegexAutomata/Nfa/Thompson/PikeVM.lean:66-67"
section
namespace Leangrep
namespace RegexAutomata
open Util
namespace Util
namespace SparseSet
/-- The members, in insertion order. -/
def members (s : SparseSet) : List StateID := (List.range s.len).map fun i => s.dense[i]!
end SparseSet
end Util
end RegexAutomata
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/RegexAutomata/Nfa/Thompson/PikeVM.lean:69-71"
section
namespace Leangrep
namespace RegexAutomata
open Util
namespace Util
namespace SparseSet
def Wf (s : SparseSet) (cap : Nat) : Prop :=
  s.dense.size = cap ∧ s.sparse.size = cap ∧ s.len ≤ cap ∧
    ∀ i, i < s.len → (s.dense[i]!).asUsize < cap ∧ (s.sparse[(s.dense[i]!).asUsize]!).asUsize = i
end SparseSet
end Util
end RegexAutomata
end Leangrep
end
