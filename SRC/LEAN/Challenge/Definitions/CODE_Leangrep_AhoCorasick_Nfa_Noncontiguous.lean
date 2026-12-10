import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Util_Special
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Alphabet

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:45-46"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
/-- The dead state: every transition out of it leads back to it. -/
def DEAD : Nat := 0
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:47-48"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
/-- The fail state: `followTransition` returns it for "no transition". It is never entered. -/
def FAIL : Nat := 1
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:50-51"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
/-- `ByteClasses::alphabet_len` of aho-corasick: the number of classes. -/
def alphabetLen (classes : ByteClasses) : Nat := (classes.get 255).toNat + 1
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:53-56"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
/-- `ByteClasses::stride2` of aho-corasick: the least `k` with `alphabetLen ≤ 2^k`. -/
def stride2 (classes : ByteClasses) : Nat :=
  let n := alphabetLen classes
  if n ≤ 1 then 0 else Nat.log2 (n - 1) + 1
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:58-62"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
/-- A transition of the trie: on `byte`, to state `next`. -/
structure Transition where
  byte : UInt8
  next : Nat
  deriving Inhabited, Repr, BEq
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:64-72"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
/-- A state. `sparse` is sorted by byte; `dense`, when not 0, is the offset of this state's row
in `NFA.dense`; `matches` are pattern IDs, the state's own first. -/
structure State where
  sparse : Array Transition := #[]
  dense : Nat := 0
  «matches» : Array Nat := #[]
  fail : Nat := 0
  depth : Nat := 0
  deriving Inhabited, Repr
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:76-76"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
namespace State
def isMatch (self : State) : Bool := !self.«matches».isEmpty
end State
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:80-88"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
/-- The noncontiguous NFA. -/
structure NFA where
  states : Array State := #[]
  dense : Array Nat := #[]
  patternLens : Array Nat := #[]
  byteClasses : ByteClasses := ByteClasses.singletons
  maxPatternLen : Nat := 0
  special : Special := {}
  deriving Inhabited
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:90-97"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
/-- The transition on `byte` in a list sorted by byte, or `FAIL`. -/
def followTransitionSparse (sparse : @& Array Transition) (byte : UInt8) (i : Nat := 0) : Nat :=
  if h : i < sparse.size then
    let t := sparse[i]
    if byte ≤ t.byte then (if byte == t.byte then t.next else FAIL)
    else followTransitionSparse sparse byte (i + 1)
  else FAIL
termination_by sparse.size - i
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:99-108"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
/-- `(byte, next)` put in its place in a list sorted by byte; an entry for `byte` is replaced. -/
def insertTransition (sparse : Array Transition) (byte : UInt8) (next : Nat) (i : Nat := 0) :
    Array Transition :=
  if h : i < sparse.size then
    let t := sparse[i]
    if byte < t.byte then sparse.insertIdx i ⟨byte, next⟩ (Nat.le_of_lt h)
    else if byte == t.byte then sparse.set i ⟨byte, next⟩
    else insertTransition sparse byte next (i + 1)
  else sparse.push ⟨byte, next⟩
termination_by sparse.size - i
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:112-116"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
namespace NFA
/-- `follow_transition`: the transition of `sid` on `byte`, without failure transitions. -/
@[inline] def followTransition (self : @& NFA) (sid : Nat) (byte : UInt8) : Nat :=
  let s := self.states[sid]!
  if s.dense == 0 then followTransitionSparse s.sparse byte
  else self.dense[s.dense + (self.byteClasses.get byte).toNat]!
end NFA
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:118-124"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
namespace NFA
/-- `add_transition`. -/
def addTransition (self : NFA) (prev : Nat) (byte : UInt8) (next : Nat) : NFA :=
  let d := self.states[prev]!.dense
  let cls := (self.byteClasses.get byte).toNat
  let self := if d != 0 then { self with dense := self.dense.set! (d + cls) next } else self
  { self with states := self.states.modify prev fun s =>
      { s with sparse := insertTransition s.sparse byte next } }
end NFA
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:126-129"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
namespace NFA
/-- `init_full_state`: a transition to `next` on every byte. -/
def initFullState (self : NFA) (prev next : Nat) : NFA :=
  { self with states := self.states.modify prev fun s =>
      { s with sparse := Array.ofFn (n := 256) fun i => ⟨i.val.toUInt8, next⟩ } }
end NFA
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:131-133"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
namespace NFA
/-- `add_match`: `pid` at the end of the matches of `sid`. -/
def addMatch (self : NFA) (sid pid : Nat) : NFA :=
  { self with states := self.states.modify sid fun s => { s with «matches» := s.«matches».push pid } }
end NFA
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:135-139"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
namespace NFA
/-- `copy_matches`: the matches of `src` at the end of those of `dst`. -/
def copyMatches (self : NFA) (src dst : Nat) : NFA :=
  let ms := self.states[src]!.«matches»
  if ms.isEmpty then self else
  { self with states := self.states.modify dst fun s => { s with «matches» := s.«matches» ++ ms } }
end NFA
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:141-142"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
namespace NFA
def setFail (self : NFA) (sid fail : Nat) : NFA :=
  { self with states := self.states.modify sid fun s => { s with fail } }
end NFA
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:144-147"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
namespace NFA
/-- `alloc_dense_state`: a row of `FAIL`; its offset. -/
def allocDenseState (self : NFA) : NFA × Nat :=
  let id := self.dense.size
  ({ self with dense := self.dense ++ Array.replicate (alphabetLen self.byteClasses) FAIL }, id)
end NFA
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:149-152"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
namespace NFA
/-- `alloc_state`: a state with no transition, failing to the unanchored start state; its ID. -/
def allocState (self : NFA) (depth : Nat) : NFA × Nat :=
  let id := self.states.size
  ({ self with states := self.states.push { fail := self.special.startUnanchoredId, depth } }, id)
end NFA
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:154-162"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
namespace NFA
/-- The loop of `next_state`: follow failure transitions until `byte` has a transition. `fuel`
bounds the failure transitions followed; `nextState` gives it more than any chain has. -/
def nextStateGo (self : @& NFA) (anchored : Bool) (byte : UInt8) (fuel sid : Nat) : Nat :=
  let next := self.followTransition sid byte
  if next != FAIL then next
  else if anchored then DEAD
  else match fuel with
    | 0 => DEAD
    | fuel + 1 => nextStateGo self anchored byte fuel self.states[sid]!.fail
end NFA
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:164-166"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
namespace NFA
/-- `Automaton::next_state`. -/
@[inline] def nextState (self : @& NFA) (anchored : Bool) (sid : Nat) (byte : UInt8) : Nat :=
  self.nextStateGo anchored byte (self.maxPatternLen + 1) sid
end NFA
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:168-170"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
namespace NFA
/-- `Automaton::start_state`. -/
def startState (self : NFA) (anchored : Bool) : Nat :=
  if anchored then self.special.startAnchoredId else self.special.startUnanchoredId
end NFA
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:172-172"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
namespace NFA
@[inline] def isSpecial (self : @& NFA) (sid : Nat) : Bool := sid ≤ self.special.maxSpecialId
end NFA
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:173-173"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
namespace NFA
@[inline] def isDead (_self : @& NFA) (sid : Nat) : Bool := sid == DEAD
end NFA
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:174-174"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
namespace NFA
@[inline] def isMatch (self : @& NFA) (sid : Nat) : Bool := sid != DEAD && sid ≤ self.special.maxMatchId
end NFA
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:178-178"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
namespace NFA
@[inline] def patternLen (self : @& NFA) (pid : Nat) : Nat := self.patternLens[pid]!
end NFA
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:180-180"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
namespace NFA
@[inline] def matchPattern (self : @& NFA) (sid index : Nat) : Nat := self.states[sid]!.«matches»[index]!
end NFA
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:182-184"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
namespace NFA
/-- `swap_states`. -/
def swapStates (self : NFA) (id1 id2 : Nat) : NFA :=
  { self with states := self.states.swapIfInBounds id1 id2 }
end NFA
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:186-198"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
namespace NFA
/-- `remap`: every state ID held by a state, through `map`. -/
def remap (self : NFA) (map : Nat → Nat) : NFA :=
  let alen := alphabetLen self.byteClasses
  let (states, dense) := (List.range self.states.size).foldl (init := (self.states, self.dense))
    fun (states, dense) i =>
      let d := states[i]!.dense
      let states := states.modify i fun s =>
        { s with fail := map s.fail, sparse := s.sparse.map fun t => { t with next := map t.next } }
      let dense := if d != 0 then
          (List.range alen).foldl (fun dense c => dense.modify (d + c) map) dense
        else dense
      (states, dense)
  { self with states, dense }
end NFA
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:202-205"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
/-- `Remapper`: the permutation of the states made by a sequence of swaps. `map[i]` is the ID,
before any swap, of the state now at index `i`. -/
structure Remapper where
  map : Array Nat
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:209-210"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
namespace Remapper
/-- `Remapper::new`: the identity. -/
def new (nfa : NFA) : Remapper := ⟨Array.range nfa.states.size⟩
end Remapper
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:212-215"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
namespace Remapper
/-- `Remapper::swap`: swap two states, and remember it. -/
def swap (self : Remapper) (nfa : NFA) (id1 id2 : Nat) : Remapper × NFA :=
  if id1 == id2 then (self, nfa)
  else (⟨self.map.swapIfInBounds id1 id2⟩, nfa.swapStates id1 id2)
end Remapper
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:217-221"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
namespace Remapper
/-- `Remapper::remap`: rewrite every state ID in `nfa` to where its state now is. -/
def remap (self : Remapper) (nfa : NFA) : NFA :=
  let inv := (List.range self.map.size).foldl (fun inv i => inv.set! self.map[i]! i)
    (Array.replicate self.map.size 0)
  nfa.remap fun sid => inv[sid]!
end Remapper
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:225-226"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
/-- `Builder::dense_depth`'s default: states whose `depth` is below it get a dense row. -/
def denseDepth : Nat := 3
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:228-243"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
/-- The walk of one needle in `build_trie`, from byte `depth` at state `prev`: the state the
needle ends in, or `none` when the walk passes a match state (an earlier needle is a proper
prefix of this one, which can therefore never be the leftmost-first match). -/
def buildTrieGo (pat : @& ByteArray) (nfa : NFA) (byteset : ByteClassSet) (depth prev : Nat) :
    NFA × ByteClassSet × Option Nat :=
  if h : depth < pat.size then
    if nfa.states[prev]!.isMatch then (nfa, byteset, none) else
    let b := pat[depth]
    let byteset := byteset.setRange b b
    let next := nfa.followTransition prev b
    if next != FAIL then buildTrieGo pat nfa byteset (depth + 1) next
    else
      let (nfa, next) := nfa.allocState depth
      buildTrieGo pat (nfa.addTransition prev b next) byteset (depth + 1) next
  else (nfa, byteset, some prev)
termination_by pat.size - depth
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:245-254"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
/-- `build_trie`: every needle walked from the unanchored start state. -/
def buildTrie (nfa : NFA) (patterns : Array ByteArray) : NFA × ByteClassSet :=
  (List.range patterns.size).foldl (init := (nfa, ByteClassSet.empty)) fun (nfa, byteset) pid =>
    let pat := patterns[pid]!
    let nfa := { nfa with
      maxPatternLen := max nfa.maxPatternLen pat.size
      patternLens := nfa.patternLens.push pat.size }
    match buildTrieGo pat nfa byteset 0 nfa.special.startUnanchoredId with
    | (nfa, byteset, none) => (nfa, byteset)
    | (nfa, byteset, some prev) => (nfa.addMatch prev pid, byteset)
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:256-258"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
/-- `init_unanchored_start_state`: both start states fail on every byte. -/
def initUnanchoredStartState (nfa : NFA) : NFA :=
  (nfa.initFullState nfa.special.startUnanchoredId FAIL).initFullState nfa.special.startAnchoredId FAIL
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:260-261"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
/-- `add_dead_state_loop`. -/
def addDeadStateLoop (nfa : NFA) : NFA := nfa.initFullState DEAD DEAD
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:263-270"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
/-- `set_anchored_start_state`: the anchored start state has the unanchored one's transitions
and matches, and fails to the dead state. -/
def setAnchoredStartState (nfa : NFA) : NFA :=
  let uid := nfa.special.startUnanchoredId
  let aid := nfa.special.startAnchoredId
  let sparse := nfa.states[uid]!.sparse
  let nfa := { nfa with states := nfa.states.modify aid fun s => { s with sparse } }
  (nfa.copyMatches uid aid).setFail aid DEAD
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:272-277"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
/-- `add_unanchored_start_state_loop`: the unanchored start state stays on a byte no needle
starts with. -/
def addUnanchoredStartStateLoop (nfa : NFA) : NFA :=
  let uid := nfa.special.startUnanchoredId
  { nfa with states := nfa.states.modify uid fun s =>
      { s with sparse := s.sparse.map fun t => if t.next == FAIL then { t with next := uid } else t } }
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:279-290"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
/-- `densify`: a dense row for every state near the start (not for the dead and fail states). -/
def densify (nfa : NFA) : NFA :=
  (List.range nfa.states.size).foldl (init := nfa) fun nfa sid =>
    if sid == DEAD || sid == FAIL then nfa
    else if nfa.states[sid]!.depth ≥ denseDepth then nfa
    else
      let (nfa, dense) := nfa.allocDenseState
      let sparse := nfa.states[sid]!.sparse
      let classes := nfa.byteClasses
      let nfa := { nfa with states := nfa.states.modify sid fun s => { s with dense } }
      { nfa with dense := sparse.foldl (init := nfa.dense) fun row t =>
          row.set! (dense + (classes.get t.byte).toNat) t.next }
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:292-299"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
/-- One child `t` of state `id` in `fill_failure_transitions`: a match state fails to the dead
state; any other fails where its parent's failure state goes on the same byte, and gets that
state's matches after its own. -/
def fillChild (nfa : NFA) (id : Nat) (t : Transition) : NFA :=
  if nfa.states[t.next]!.isMatch then nfa.setFail t.next DEAD
  else
    let fail := nfa.nextState false nfa.states[id]!.fail t.byte
    (nfa.setFail t.next fail).copyMatches fail t.next
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:301-312"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
/-- The breadth-first loop of `fill_failure_transitions`, a level at a time: `level` holds the
states of one depth, in the order Rust's queue has them; each child of each of them gets its
failure transition, and the children are the next level. The last argument bounds the levels:
`maxPatternLen` of them hold every state. -/
def fillLevels (nfa : NFA) (level : Array Nat) : Nat → NFA
  | 0 => nfa
  | fuel + 1 =>
    if level.isEmpty then nfa else
    let (nfa, next) := level.foldl (init := (nfa, (#[] : Array Nat))) fun (nfa, next) id =>
      nfa.states[id]!.sparse.foldl (init := (nfa, next)) fun (nfa, next) t =>
        (fillChild nfa id t, next.push t.next)
    fillLevels nfa next fuel
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:314-323"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
/-- `fill_failure_transitions`. The children of the start state fail to it (what `allocState`
set), or to the dead state when they are match states; they are the first level. -/
def fillFailureTransitions (nfa : NFA) : NFA :=
  let uid := nfa.special.startUnanchoredId
  let (nfa, level) := nfa.states[uid]!.sparse.foldl (init := (nfa, (#[] : Array Nat)))
    fun (nfa, level) t =>
      if t.next == uid then (nfa, level)
      else
        (if nfa.states[t.next]!.isMatch then nfa.setFail t.next DEAD else nfa, level.push t.next)
  fillLevels nfa level nfa.maxPatternLen
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:325-336"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
/-- `close_start_state_loop_for_leftmost`: when the start state is a match state (an empty
needle), it does not stay on a byte no needle starts with: the search is over. -/
def closeStartStateLoopForLeftmost (nfa : NFA) : NFA :=
  let uid := nfa.special.startUnanchoredId
  let start := nfa.states[uid]!
  if !start.isMatch then nfa else
  let classes := nfa.byteClasses
  let nfa := if start.dense == 0 then nfa else
    { nfa with dense := start.sparse.foldl (init := nfa.dense) fun dense t =>
        if t.next == uid then dense.set! (start.dense + (classes.get t.byte).toNat) DEAD else dense }
  { nfa with states := nfa.states.modify uid fun s =>
      { s with sparse := s.sparse.map fun t => if t.next == uid then { t with next := DEAD } else t } }
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:338-358"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
/-- `shuffle`: the match states are moved to the IDs from 2 on, and the two start states to the
two IDs after them, so that `isSpecial` and `isMatch` are comparisons. (The match states are
first gathered from 4 on; the two start states, at 2 and 3, are then swapped with the last two
of them.) -/
def shuffle (nfa : NFA) : NFA :=
  let oldUid := nfa.special.startUnanchoredId
  let oldAid := nfa.special.startAnchoredId
  let (remapper, nfa, nextAvail) := (List.range nfa.states.size).foldl
    (init := (Remapper.new nfa, nfa, 4)) fun (remapper, nfa, nextAvail) sid =>
      if sid < 4 || !nfa.states[sid]!.isMatch then (remapper, nfa, nextAvail)
      else
        let (remapper, nfa) := remapper.swap nfa sid nextAvail
        (remapper, nfa, nextAvail + 1)
  let newAid := nextAvail - 1
  let (remapper, nfa) := remapper.swap nfa oldAid newAid
  let newUid := nextAvail - 2
  let (remapper, nfa) := remapper.swap nfa oldUid newUid
  let maxMatchId := if nfa.states[newAid]!.isMatch then newAid else nextAvail - 3
  let nfa := { nfa with special := { nfa.special with
    maxMatchId, startUnanchoredId := newUid, startAnchoredId := newAid } }
  remapper.remap nfa
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:360-374"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
/-- The first half of `Compiler::compile`: the trie of the needles with its two start states and
its dense rows, before any failure transition is computed. -/
def NFA.trie (patterns : Array ByteArray) : NFA :=
  -- Index 0 of `dense` means "no dense row", so a first entry keeps a real row off it.
  let nfa : NFA := { dense := #[DEAD] }
  let (nfa, _) := nfa.allocState 0
  let (nfa, _) := nfa.allocState 0
  let (nfa, uid) := nfa.allocState 0
  let nfa := { nfa with special := { nfa.special with startUnanchoredId := uid } }
  let (nfa, aid) := nfa.allocState 0
  let nfa := { nfa with special := { nfa.special with startAnchoredId := aid } }
  let nfa := addDeadStateLoop (initUnanchoredStartState nfa)
  let (nfa, byteset) := buildTrie nfa patterns
  let nfa := { nfa with byteClasses := byteset.byteClasses }
  densify (addUnanchoredStartStateLoop (setAnchoredStartState nfa))
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:376-378"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
/-- `Compiler::compile` up to the shuffle: the trie with its failure transitions. -/
def NFA.unshuffled (patterns : Array ByteArray) : NFA :=
  closeStartStateLoopForLeftmost (fillFailureTransitions (NFA.trie patterns))
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Nfa/Noncontiguous.lean:380-383"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick.Util (Special)
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet)
/-- `Compiler::compile` (`Builder::build`): the NFA of the needles. -/
def NFA.new (patterns : Array ByteArray) : NFA :=
  let nfa := shuffle (NFA.unshuffled patterns)
  { nfa with special := { nfa.special with maxSpecialId := nfa.special.maxMatchId } }
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end
