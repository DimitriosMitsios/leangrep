import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Alphabet
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Captures
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Look
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Primitives
import Challenge.Definitions.CODE_Leangrep_RegexSyntax_Hir

-- copied from "CODE/Leangrep/RegexAutomata/Nfa/Thompson/Nfa.lean:36-41"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open RegexSyntax.Hir (Look LookSet)
open Util.Look (LookMatcher)
open Util.Captures (GroupInfo )
open Util.Alphabet (ByteClassSet ByteClasses)
/-- A transition on the bytes `start` to `end`, both included, to the state `next`. -/
structure Transition where
  start : UInt8
  «end» : UInt8
  next : StateID
  deriving BEq, Hashable, Repr, Inhabited
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Nfa/Thompson/Nfa.lean:65-68"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open RegexSyntax.Hir (Look LookSet)
open Util.Look (LookMatcher)
open Util.Captures (GroupInfo )
open Util.Alphabet (ByteClassSet ByteClasses)
/-- Non-overlapping transitions sorted by byte range. -/
structure SparseTransitions where
  transitions : Array Transition
  deriving BEq, Repr, Inhabited
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Nfa/Thompson/Nfa.lean:89-107"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open RegexSyntax.Hir (Look LookSet)
open Util.Look (LookMatcher)
open Util.Captures (GroupInfo )
open Util.Alphabet (ByteClassSet ByteClasses)
/-- A state of a Thompson NFA. -/
inductive State where
  /-- One transition on a contiguous range of bytes. -/
  | byteRange (trans : Transition)
  /-- Several transitions; no byte matches more than one. -/
  | sparse (s : SparseTransitions)
  /-- A conditional epsilon transition, taken if the assertion holds. -/
  | look (look : Look) (next : StateID)
  /-- Epsilon transitions to each alternate; earlier ones are preferred. -/
  | union (alternates : Array StateID)
  /-- A union of exactly two alternates, `alt1` preferred. -/
  | binaryUnion (alt1 alt2 : StateID)
  /-- An epsilon transition that records the current position in capture slot `slot`. -/
  | capture (next : StateID) (patternId : PatternID) (groupIndex : SmallIndex) (slot : SmallIndex)
  /-- A dead state: no transitions. -/
  | fail
  /-- A match of pattern `patternId`. -/
  | «match» (patternId : PatternID)
  deriving Repr, Inhabited
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Nfa/Thompson/Nfa.lean:156-181"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open RegexSyntax.Hir (Look LookSet)
open Util.Look (LookMatcher)
open Util.Captures (GroupInfo )
open Util.Alphabet (ByteClassSet ByteClasses)
/-- A Thompson NFA: states, start states, capture groups, and facts computed while building. -/
structure NFA where
  states : Array State := #[]
  startAnchored : StateID := StateID.ZERO
  startUnanchored : StateID := StateID.ZERO
  /-- The anchored start state of each pattern. -/
  startPatterns : Array StateID := #[]
  groupInfo : GroupInfo := {}
  /-- The boundaries of the byte equivalence classes, collected as states are added. Two
  bytes in one class never decide between a match and a non-match. -/
  byteClassSet : ByteClassSet := {}
  /-- `byteClassSet` as a map from byte to class, computed by `intoNfa`. -/
  byteClasses : ByteClasses := ByteClasses.empty
  /-- Is there a capture state? -/
  hasCapture : Bool := false
  /-- Can some pattern match the empty string (is a match state reachable from a pattern's
  start through epsilon transitions)? -/
  hasEmpty : Bool := false
  utf8 : Bool := false
  reverse : Bool := false
  lookMatcher : LookMatcher := {}
  /-- Every assertion in some look state. -/
  lookSetAny : LookSet := LookSet.empty
  /-- Every assertion reachable from some pattern's start through epsilon transitions. -/
  lookSetPrefixAny : LookSet := LookSet.empty
  deriving Inhabited
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Nfa/Thompson/Nfa.lean:195-195"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open RegexSyntax.Hir (Look LookSet)
open Util.Look (LookMatcher)
open Util.Captures (GroupInfo )
open Util.Alphabet (ByteClassSet ByteClasses)
namespace NFA
def state (self : NFA) (id : StateID) : State := self.states[id.asUsize]!
end NFA
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Nfa/Thompson/Nfa.lean:204-204"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open RegexSyntax.Hir (Look LookSet)
open Util.Look (LookMatcher)
open Util.Captures (GroupInfo )
open Util.Alphabet (ByteClassSet ByteClasses)
namespace NFA
def isReverse (self : NFA) : Bool := self.reverse
end NFA
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end
