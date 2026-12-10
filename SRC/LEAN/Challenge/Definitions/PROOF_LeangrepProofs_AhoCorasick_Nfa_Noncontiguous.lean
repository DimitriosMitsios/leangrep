import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Nfa_Noncontiguous
import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Util_Special
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Alphabet

-- copied from "PROOF/LeangrepProofs/AhoCorasick/Nfa/Noncontiguous.lean:31-35"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick
/-- A trie edge: `t` is where `s` goes on `b`, and `t` is a state of the trie proper (not the fail
state, the dead state, or the start state, which the start state returns to on a byte no needle
starts with). -/
def NFA.Edge (nfa : NFA) (s : Nat) (b : UInt8) (t : Nat) : Prop :=
  nfa.followTransition s b = t ∧ t ≠ FAIL ∧ t ≠ DEAD ∧ t ≠ nfa.special.startUnanchoredId
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/AhoCorasick/Nfa/Noncontiguous.lean:37-42"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick
/-- `nfa.Lab s buf lo hi`: the bytes `buf[lo:hi]` lead from the unanchored start state to `s` along
trie edges. -/
inductive NFA.Lab (nfa : NFA) : Nat → ByteArray → Nat → Nat → Prop where
  | start (buf : ByteArray) (lo : Nat) : NFA.Lab nfa nfa.special.startUnanchoredId buf lo lo
  | step {s t : Nat} {buf : ByteArray} {lo hi : Nat} :
      NFA.Lab nfa s buf lo hi → NFA.Edge nfa s buf[hi]! t → NFA.Lab nfa t buf lo (hi + 1)
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/AhoCorasick/Nfa/Noncontiguous.lean:463-472"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet ByteSet)
open Leangrep.RegexAutomata.Util.Alphabet.ByteSet
/-- The NFA of `NFA.trie` before `buildTrie`: four states and the start states' transitions. -/
def nfa0 : NFA :=
  let nfa : NFA := { dense := #[DEAD] }
  let (nfa, _) := nfa.allocState 0
  let (nfa, _) := nfa.allocState 0
  let (nfa, uid) := nfa.allocState 0
  let nfa := { nfa with special := { nfa.special with startUnanchoredId := uid } }
  let (nfa, aid) := nfa.allocState 0
  let nfa := { nfa with special := { nfa.special with startAnchoredId := aid } }
  addDeadStateLoop (initUnanchoredStartState nfa)
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/AhoCorasick/Nfa/Noncontiguous.lean:1964-1966"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet ByteSet)
open Leangrep.RegexAutomata.Util.Alphabet.ByteSet
/-- `addUnanchoredStartStateLoop`'s map on the root's transitions. -/
def loopMap (uid : Nat) (sp : Array Transition) : Array Transition :=
  sp.map fun t => if t.next == FAIL then { t with next := uid } else t
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/AhoCorasick/Nfa/Noncontiguous.lean:4568-4570"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet ByteSet)
open Leangrep.RegexAutomata.Util.Alphabet.ByteSet
/-- A state with its failure state and its transitions' targets renamed. -/
def renSt (f : Nat → Nat) (s : State) : State :=
  { s with fail := f s.fail, sparse := s.sparse.map fun t => { t with next := f t.next } }
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/AhoCorasick/Nfa/Noncontiguous.lean:4760-4780"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet ByteSet)
open Leangrep.RegexAutomata.Util.Alphabet.ByteSet
/-- `S` is `N` with the state `s` moved to `π s` (`τ` is the inverse) and every ID renamed by `π`. -/
structure Ren (N S : NFA) (π τ : Nat → Nat) : Prop where
  size : S.states.size = N.states.size
  size4 : 4 ≤ N.states.size
  πlt : ∀ s, s < N.states.size → π s < N.states.size
  τlt : ∀ i, i < N.states.size → τ i < N.states.size
  ππ : ∀ s, s < N.states.size → τ (π s) = s
  ττ : ∀ i, i < N.states.size → π (τ i) = i
  π0 : π 0 = 0
  π1 : π 1 = 1
  st : ∀ i, i < N.states.size → S.states[i]! = renSt π N.states[τ i]!
  drow : ∀ s, s < N.states.size → N.states[s]!.dense ≠ 0 → ∀ x : Nat, N.states[s]!.dense ≤ x →
    x < N.states[s]!.dense + alphabetLen N.byteClasses → S.dense[x]! = π N.dense[x]!
  dany : ∀ x : Nat, S.dense[x]! = π N.dense[x]! ∨ S.dense[x]! = N.dense[x]!
  dsz : S.dense.size = N.dense.size
  bc : S.byteClasses = N.byteClasses
  pl : S.patternLens = N.patternLens
  mx : S.maxPatternLen = N.maxPatternLen
  uid : S.special.startUnanchoredId = π N.special.startUnanchoredId
  mm : ∃ a, 4 ≤ a ∧ a ≤ N.states.size ∧ S.special.maxMatchId = a - 3 ∧
    ∀ i, 2 ≤ i → i < N.states.size → S.states[i]!.isMatch = decide (i < a - 2)
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end
