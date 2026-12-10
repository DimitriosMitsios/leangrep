import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Dfa
import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Nfa_Noncontiguous
import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Packed_RabinKarp

-- copied from "CODE/Leangrep/AhoCorasick/Automaton.lean:21-29"
section
namespace Leangrep
namespace AhoCorasick
open Packed (Match)
/-- `Automaton`: what `tryFindFwd` needs of an Aho-Corasick automaton. -/
class Automaton (A : Type) where
  startState : A → Bool → Nat
  nextState : A → Bool → Nat → UInt8 → Nat
  isSpecial : A → Nat → Bool
  isDead : A → Nat → Bool
  isMatch : A → Nat → Bool
  patternLen : A → Nat → Nat
  matchPattern : A → Nat → Nat → Nat
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Automaton.lean:31-38"
section
namespace Leangrep
namespace AhoCorasick
open Packed (Match)
instance : Automaton Nfa.Noncontiguous.NFA where
  startState := Nfa.Noncontiguous.NFA.startState
  nextState := Nfa.Noncontiguous.NFA.nextState
  isSpecial := Nfa.Noncontiguous.NFA.isSpecial
  isDead := Nfa.Noncontiguous.NFA.isDead
  isMatch := Nfa.Noncontiguous.NFA.isMatch
  patternLen := Nfa.Noncontiguous.NFA.patternLen
  matchPattern := Nfa.Noncontiguous.NFA.matchPattern
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Automaton.lean:40-47"
section
namespace Leangrep
namespace AhoCorasick
open Packed (Match)
instance : Automaton DFA where
  startState dfa _ := dfa.startState
  nextState dfa _ := dfa.nextState
  isSpecial := DFA.isSpecial
  isDead := DFA.isDead
  isMatch := DFA.isMatch
  patternLen := DFA.patternLen
  matchPattern := DFA.matchPattern
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Automaton.lean:49-52"
section
namespace Leangrep
namespace AhoCorasick
open Packed (Match)
/-- `get_match`: match number `index` of match state `sid`, ending at `pos`. -/
@[inline] def getMatch {A : Type} [Automaton A] (aut : A) (sid index pos : Nat) : Match :=
  let pid := Automaton.matchPattern aut sid index
  ⟨pid, pos - Automaton.patternLen aut pid, pos⟩
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Automaton.lean:54-70"
section
namespace Leangrep
namespace AhoCorasick
open Packed (Match)
/-- The loop of `try_find_fwd_imp`: from `pos` in state `sid`, with the last match seen. The
search goes on after a match (a longer needle of an earlier ID may start at the same place)
and ends in the dead state or at `stop`. -/
@[specialize] def findFwdGo {A : Type} [Automaton A] (aut : A) (hay : @& ByteArray)
    (anchored : Bool) (start stop pos sid : Nat) (mat : Option Match) : Option Match :=
  if pos < stop then
    let sid := Automaton.nextState aut anchored sid hay[pos]!
    if Automaton.isSpecial aut sid then
      if Automaton.isDead aut sid then mat
      else if Automaton.isMatch aut sid then
        let m := getMatch aut sid 0 (pos + 1)
        findFwdGo aut hay anchored start stop (pos + 1) sid
          (if anchored && m.start > start then mat else some m)
      else findFwdGo aut hay anchored start stop (pos + 1) sid mat
    else findFwdGo aut hay anchored start stop (pos + 1) sid mat
  else mat
termination_by stop - pos
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Automaton.lean:72-79"
section
namespace Leangrep
namespace AhoCorasick
open Packed (Match)
/-- `try_find_fwd`: the leftmost-first needle in `hay[start : stop]` (anchored: at `start`). -/
@[specialize] def tryFindFwd {A : Type} [Automaton A] (aut : A) (hay : @& ByteArray)
    (anchored : Bool) (start stop : Nat) : Option Match :=
  let stop := min stop hay.size
  if start > stop then none else
  let sid := Automaton.startState aut anchored
  let mat := if Automaton.isMatch aut sid then some (getMatch aut sid 0 start) else none
  findFwdGo aut hay anchored start stop start sid mat
end AhoCorasick
end Leangrep
end
