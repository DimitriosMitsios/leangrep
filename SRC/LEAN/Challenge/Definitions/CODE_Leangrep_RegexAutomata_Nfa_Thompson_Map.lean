import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Nfa_Thompson_Nfa
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Primitives

-- copied from "CODE/Leangrep/RegexAutomata/Nfa/Thompson/Map.lean:24-31"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
/-- A bounded cache from a sorted sequence of non-overlapping transitions to the ID of the
state holding exactly those transitions. -/
structure Utf8BoundedMap where
  /-- The number of slots. -/
  capacity : Nat
  /-- The slots, indexed by hash. -/
  map : Array (Option (Array Transition × StateID))
  deriving Inhabited
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end
