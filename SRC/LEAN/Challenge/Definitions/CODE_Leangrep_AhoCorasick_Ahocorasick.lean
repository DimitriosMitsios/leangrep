import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Automaton
import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Dfa
import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Nfa_Noncontiguous
import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Packed_RabinKarp

-- copied from "CODE/Leangrep/AhoCorasick/Ahocorasick.lean:25-29"
section
namespace Leangrep
namespace AhoCorasick
open Packed (Match)
/-- `AhoCorasickKind`: which automaton an `AhoCorasick` holds. -/
inductive AhoCorasickKind where
  | noncontiguousNFA
  | dfa
  deriving BEq, Repr, Inhabited
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Ahocorasick.lean:31-35"
section
namespace Leangrep
namespace AhoCorasick
open Packed (Match)
/-- `AhoCorasick`: a searcher for a set of needles. -/
inductive AhoCorasick where
  | noncontiguous (nfa : Nfa.Noncontiguous.NFA)
  | dfa (dfa : DFA)
  deriving Inhabited
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Ahocorasick.lean:39-45"
section
namespace Leangrep
namespace AhoCorasick
open Packed (Match)
namespace AhoCorasick
/-- `AhoCorasickBuilder::build`: the automaton of the kind asked for, from the noncontiguous NFA
of the needles. -/
def new (kind : AhoCorasickKind) (patterns : Array ByteArray) : AhoCorasick :=
  let nfa := Nfa.Noncontiguous.NFA.new patterns
  match kind with
  | AhoCorasickKind.noncontiguousNFA => .noncontiguous nfa
  | AhoCorasickKind.dfa => .dfa (DFA.fromNoncontiguous nfa)
end AhoCorasick
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Ahocorasick.lean:47-51"
section
namespace Leangrep
namespace AhoCorasick
open Packed (Match)
namespace AhoCorasick
/-- `AhoCorasick::find`: the leftmost-first needle in `hay[start : stop]`. -/
def find (self : AhoCorasick) (hay : @& ByteArray) (start stop : Nat) : Option Match :=
  match self with
  | .noncontiguous n => tryFindFwd n hay false start stop
  | .dfa d => tryFindFwd d hay false start stop
end AhoCorasick
end AhoCorasick
end Leangrep
end
