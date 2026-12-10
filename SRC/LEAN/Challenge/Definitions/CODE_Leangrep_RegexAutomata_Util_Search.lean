import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Primitives

-- copied from "CODE/Leangrep/RegexAutomata/Util/Search.lean:38-42"
section
namespace Leangrep
namespace RegexAutomata
/-- A half-open byte range `[start, end)`. -/
structure Span where
  start : Nat
  «end» : Nat
  deriving BEq, Hashable, Inhabited
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Search.lean:67-75"
section
namespace Leangrep
namespace RegexAutomata
/-- The kind of anchored search to run. -/
inductive Anchored where
  /-- A match may start anywhere at or after the start of the search. -/
  | no
  /-- A match must start at the start of the search. -/
  | yes
  /-- Like `yes`, and only for this pattern. -/
  | pattern (pid : PatternID)
  deriving BEq, Repr, Inhabited
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Search.lean:89-102"
section
namespace Leangrep
namespace RegexAutomata
/-- The parameters of a search: the haystack, the span to search, the anchored mode, and
whether to stop at the earliest match. -/
structure Input where
  haystack : ByteArray
  span : Span
  anchored : Anchored
  earliest : Bool
  /-- The logical haystack's start: look-around treats it as the start of the haystack and
  never looks before it (not Rust's; see the module header). -/
  haystackStart : Nat := 0
  /-- The logical haystack's end: a search reads no byte at or after it, and its end of input is
  there (not Rust's; see the module header). By default the haystack's size. -/
  haystackEnd : Nat := haystack.size
  deriving Inhabited
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Search.lean:132-133"
section
namespace Leangrep
namespace RegexAutomata
namespace Input
@[inline]
def start (self : Input) : Nat := self.span.start
end Input
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Search.lean:134-135"
section
namespace Leangrep
namespace RegexAutomata
namespace Input
@[inline]
def «end» (self : Input) : Nat := self.span.end
end Input
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Search.lean:145-146"
section
namespace Leangrep
namespace RegexAutomata
namespace Input
/-- The bytes a search of `self` reads: its haystack up to its end (A-80). -/
def logical (self : Input) : ByteArray := self.haystack.extract 0 self.haystackEnd
end Input
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Search.lean:148-149"
section
namespace Leangrep
namespace RegexAutomata
namespace Input
/-- The same search on the copy of the haystack cut at its end. -/
def cut (self : Input) : Input := { self with haystack := self.logical, haystackEnd := self.logical.size }
end Input
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Search.lean:151-155"
section
namespace Leangrep
namespace RegexAutomata
namespace Input
/-- The input a search entry runs on: the cut when the end is below the haystack's size (a copy),
`self` otherwise. Nothing sets an end below the size yet (PLAN.md P21.19), so the copy is never made. The lazy DFA
takes it only where its search would read past the end (`Hybrid.DFA.endInput`, P21.20). -/
@[inline] def toEnd (self : Input) : Input :=
  if self.haystackEnd < self.haystack.size then self.cut else self
end Input
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Search.lean:250-256"
section
namespace Leangrep
namespace RegexAutomata
/-- Which matches to report when several start at the same place. -/
inductive MatchKind where
  /-- Report all possible matches. -/
  | all
  /-- Report the leftmost match; among those, the one that comes first in the pattern. -/
  | leftmostFirst
  deriving BEq, Repr
end RegexAutomata
end Leangrep
end
