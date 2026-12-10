import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Nfa_Thompson_Nfa
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Look
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Primitives
import Challenge.Definitions.CODE_Leangrep_RegexSyntax_Hir

-- copied from "CODE/Leangrep/RegexAutomata/Nfa/Thompson/Builder.lean:33-48"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open RegexSyntax.Hir (Look)
open Util.Look (LookMatcher)
namespace Builder
/-- A state of the NFA under construction. -/
inductive State where
  /-- An epsilon transition to `next`, removed by `build`. -/
  | empty (next : StateID)
  | byteRange (trans : Transition)
  | sparse (transitions : Array Transition)
  | look (look : Look) (next : StateID)
  | captureStart (patternId : PatternID) (groupIndex : SmallIndex) (next : StateID)
  | captureEnd (patternId : PatternID) (groupIndex : SmallIndex) (next : StateID)
  /-- Alternates, earlier ones preferred. -/
  | union (alternates : Array StateID)
  /-- Alternates, later ones preferred. -/
  | unionReverse (alternates : Array StateID)
  | fail
  | «match» (patternId : PatternID)
  deriving Repr, Inhabited
end Builder
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Nfa/Thompson/Builder.lean:52-57"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open RegexSyntax.Hir (Look)
open Util.Look (LookMatcher)
namespace Builder
namespace State
/-- The one state this state leads to unconditionally, if it is that kind of state. -/
def goto : State → Option StateID
  | .empty next => some next
  | .union alternates | .unionReverse alternates =>
    if h : alternates.size = 1 then some alternates[0] else none
  | _ => none
end State
end Builder
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Nfa/Thompson/Builder.lean:69-82"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open RegexSyntax.Hir (Look)
open Util.Look (LookMatcher)
/-- Builds an NFA state by state. -/
structure Builder where
  /-- The pattern being added, between `startPattern` and `finishPattern`. -/
  patternId : Option PatternID := none
  states : Array Builder.State := #[]
  startPatterns : Array StateID := #[]
  /-- For each pattern, the name of each capture group by index. -/
  captures : Array (Array (Option String)) := #[]
  memoryStates : Nat := 0
  utf8 : Bool := false
  reverse : Bool := false
  lookMatcher : LookMatcher := {}
  sizeLimit : Option Nat := none
  deriving Inhabited
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end
