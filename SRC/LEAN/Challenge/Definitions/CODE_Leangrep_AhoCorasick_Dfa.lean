import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Nfa_Noncontiguous
import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Util_Special
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Alphabet

-- copied from "CODE/Leangrep/AhoCorasick/Dfa.lean:25-37"
section
namespace Leangrep
namespace AhoCorasick
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.AhoCorasick.Nfa
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses)
/-- The DFA. `trans[sid + class]` is the next state; `«matches»[sid / stride - 2]` are the
pattern IDs of match state `sid`. -/
structure DFA where
  trans : Array Nat := #[]
  «matches» : Array (Array Nat) := #[]
  patternLens : Array Nat := #[]
  stateLen : Nat := 0
  alphabetLen : Nat := 0
  stride2 : Nat := 0
  byteClasses : ByteClasses := ByteClasses.singletons
  maxPatternLen : Nat := 0
  special : Special := {}
  deriving Inhabited
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Dfa.lean:41-41"
section
namespace Leangrep
namespace AhoCorasick
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.AhoCorasick.Nfa
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses)
namespace DFA
def DEAD : Nat := 0
end DFA
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Dfa.lean:43-44"
section
namespace Leangrep
namespace AhoCorasick
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.AhoCorasick.Nfa
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses)
namespace DFA
/-- `Automaton::start_state` (unanchored). -/
def startState (self : DFA) : Nat := self.special.startUnanchoredId
end DFA
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Dfa.lean:46-48"
section
namespace Leangrep
namespace AhoCorasick
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.AhoCorasick.Nfa
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses)
namespace DFA
/-- `Automaton::next_state`. -/
@[inline] def nextState (self : @& DFA) (sid : Nat) (byte : UInt8) : Nat :=
  self.trans[sid + (self.byteClasses.get byte).toNat]!
end DFA
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Dfa.lean:50-50"
section
namespace Leangrep
namespace AhoCorasick
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.AhoCorasick.Nfa
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses)
namespace DFA
@[inline] def isSpecial (self : @& DFA) (sid : Nat) : Bool := sid ≤ self.special.maxSpecialId
end DFA
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Dfa.lean:51-51"
section
namespace Leangrep
namespace AhoCorasick
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.AhoCorasick.Nfa
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses)
namespace DFA
@[inline] def isDead (_self : @& DFA) (sid : Nat) : Bool := sid == DEAD
end DFA
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Dfa.lean:52-52"
section
namespace Leangrep
namespace AhoCorasick
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.AhoCorasick.Nfa
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses)
namespace DFA
@[inline] def isMatch (self : @& DFA) (sid : Nat) : Bool := sid != DEAD && sid ≤ self.special.maxMatchId
end DFA
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Dfa.lean:55-55"
section
namespace Leangrep
namespace AhoCorasick
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.AhoCorasick.Nfa
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses)
namespace DFA
@[inline] def patternLen (self : @& DFA) (pid : Nat) : Nat := self.patternLens[pid]!
end DFA
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Dfa.lean:57-58"
section
namespace Leangrep
namespace AhoCorasick
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.AhoCorasick.Nfa
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses)
namespace DFA
@[inline] def matchPattern (self : @& DFA) (sid index : Nat) : Nat :=
  self.«matches»[(sid >>> self.stride2) - 2]![index]!
end DFA
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Dfa.lean:62-76"
section
namespace Leangrep
namespace AhoCorasick
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.AhoCorasick.Nfa
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses)
/-- `sparse_iter`: `f` once for each byte class, on the class's first byte, with the state's
transition on that byte (`FAIL` for none). `b` is the byte, `prevClass` the class of the byte
before (256 before the first), `i` the position in `sparse`, which is sorted by byte. -/
@[specialize] def sparseIter {σ : Type} (sparse : @& Array Noncontiguous.Transition)
    (classes : @& ByteClasses) (f : σ → UInt8 → UInt8 → Nat → σ) (acc : σ)
    (b : Nat := 0) (prevClass : Nat := 256) (i : Nat := 0) : σ :=
  if b < 256 then
    let byte := b.toUInt8
    let cls := classes.get byte
    let hit := if h : i < sparse.size then sparse[i].byte == byte else false
    let next := if hit then sparse[i]!.next else Noncontiguous.FAIL
    let acc := if cls.toNat != prevClass then f acc byte cls next else acc
    sparseIter sparse classes f acc (b + 1) cls.toNat (if hit then i + 1 else i)
  else acc
termination_by 256 - b
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Dfa.lean:78-108"
section
namespace Leangrep
namespace AhoCorasick
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.AhoCorasick.Nfa
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses)
/-- `Builder::build_from_noncontiguous` with `finish_build_one_start` for an unanchored DFA.
A state's new ID is its old one times the stride (Rust: shifted by `stride2`). -/
def DFA.fromNoncontiguous (nnfa : Noncontiguous.NFA) : DFA :=
  let byteClasses := nnfa.byteClasses
  let stride2 := Noncontiguous.stride2 byteClasses
  let stride := 1 <<< stride2
  let stateLen := nnfa.states.size
  let numMatchStates := nnfa.special.maxMatchId - 1
  let (trans, ms) := (List.range stateLen).foldl
    (init := (Array.replicate (stateLen * stride) DFA.DEAD,
      Array.replicate numMatchStates (#[] : Array Nat)))
    fun (trans, ms) oldsid =>
      let state := nnfa.states[oldsid]!
      let newsid := oldsid * stride
      let ms := if state.isMatch then ms.set! (oldsid - 2) state.«matches» else ms
      let trans := sparseIter state.sparse byteClasses (acc := trans) fun trans byte cls oldnextsid =>
        let oldnextsid :=
          if oldnextsid == Noncontiguous.FAIL then
            if state.fail == Noncontiguous.DEAD then Noncontiguous.DEAD
            else nnfa.nextState false state.fail byte
          else oldnextsid
        trans.set! (newsid + cls.toNat) (oldnextsid * stride)
      (trans, ms)
  { trans, «matches» := ms, patternLens := nnfa.patternLens, stateLen
    alphabetLen := Noncontiguous.alphabetLen byteClasses, stride2, byteClasses
    maxPatternLen := nnfa.maxPatternLen
    special := {
      maxSpecialId := nnfa.special.maxSpecialId * stride
      maxMatchId := nnfa.special.maxMatchId * stride
      startUnanchoredId := nnfa.special.startUnanchoredId * stride
      startAnchoredId := DFA.DEAD } }
end AhoCorasick
end Leangrep
end
