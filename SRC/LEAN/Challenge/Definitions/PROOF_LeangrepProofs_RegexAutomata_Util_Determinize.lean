import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Nfa_Thompson_Nfa
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Determinize_State
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Primitives
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_SparseSet
import Challenge.Definitions.CODE_Leangrep_RegexSyntax_Hir
import Challenge.Definitions.PROOF_LeangrepProofs_RegexAutomata_Nfa_Thompson_PikeVM

-- copied from "PROOF/LeangrepProofs/RegexAutomata/Util/Determinize.lean:33-42"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (StateID PatternID)
open Leangrep.RegexSyntax.Hir (LookSet)
/-- A DFA state as a proof reads it (PLAN.md P20.17): its NFA states in order (`iterNfaStateIds`), the
look-arounds known (`lookHave`) and needed (`lookNeed`), the two look-behind flags, and, for a match
state, the patterns that match. -/
structure Decoded where
  ids : List StateID
  lookHave : LookSet
  lookNeed : LookSet
  isFromWord : Bool
  isHalfCrlf : Bool
  matchPids : Option (List PatternID)
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/RegexAutomata/Util/Determinize.lean:44-51"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (StateID PatternID)
open Leangrep.RegexSyntax.Hir (LookSet)
/-- The decoded form of a state. -/
def State.decode (s : State) : Decoded where
  ids := s.iterNfaStateIds.toList
  lookHave := s.lookHave
  lookNeed := s.lookNeed
  isFromWord := s.isFromWord
  isHalfCrlf := s.isHalfCrlf
  matchPids := s.matchPatternIds.map Array.toList
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/RegexAutomata/Util/Determinize.lean:458-461"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (StateID PatternID)
open Leangrep.RegexSyntax.Hir (LookSet)
/-- The header of a builder the NFA state IDs sit behind: the pattern IDs end where the bytes end. -/
def StateBuilderNFA.Closed (b : StateBuilderNFA) : Prop :=
  ReprSlice.patternOffsetEnd b.repr = b.repr.size ∧ 9 ≤ b.repr.size ∧
    (ReprSlice.hasPatternIds b.repr = true → 13 ≤ b.repr.size)
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/RegexAutomata/Util/Determinize.lean:571-575"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (StateID PatternID)
open Leangrep.RegexSyntax.Hir (LookSet)
open Leangrep.RegexAutomata.Nfa.Thompson (NFA)
/-- A capture state (the lazy DFA never stores one: `addNfaStates` leaves it out). -/
def _root_.Leangrep.RegexAutomata.Nfa.Thompson.NFA.isCaptureState (nfa : NFA) (q : StateID) : Bool :=
  match nfa.state q with
  | .capture .. => true
  | _ => false
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/RegexAutomata/Util/Determinize.lean:612-620"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open Leangrep.RegexAutomata.Util.Determinize
open Leangrep.RegexSyntax.Hir (LookSet)
/-- An epsilon step as the lazy DFA's closure takes it: a look state is passed when the DFA's look-arounds
(`lookHave`) hold its assertion, not when the NFA's look matcher says so (`NFA.EpsStep`). -/
def NFA.EpsStepL (nfa : NFA) (lookHave : LookSet) (a b : StateID) : Prop :=
  match nfa.state a with
  | .look l next => lookHave.contains l = true ∧ b = next
  | .union alts => b ∈ alts.toList
  | .binaryUnion x y => b = x ∨ b = y
  | .capture next .. => b = next
  | _ => False
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/RegexAutomata/Util/Determinize.lean:622-626"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open Leangrep.RegexAutomata.Util.Determinize
open Leangrep.RegexSyntax.Hir (LookSet)
/-- A chain of `EpsStepL` steps from `a` to `c`, none of whose states satisfies `S` (as `NFA.EpsReach`). -/
inductive NFA.EpsReachL (nfa : NFA) (lookHave : LookSet) (S : StateID → Prop) : StateID → StateID → Prop
  | refl (a : StateID) (ha : ¬ S a) : NFA.EpsReachL nfa lookHave S a a
  | step (a b c : StateID) (ha : ¬ S a) (h : nfa.EpsStepL lookHave a b)
      (t : NFA.EpsReachL nfa lookHave S b c) : NFA.EpsReachL nfa lookHave S a c
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/RegexAutomata/Util/Determinize.lean:646-652"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (StateID PatternID)
open Leangrep.RegexSyntax.Hir (LookSet)
open Leangrep.RegexAutomata.Nfa.Thompson (NFA)
/-- A DFA state a builder made: a closed header, then the NFA state IDs `ids` added one by one (below the
NFA's state count, none twice, no capture state), and `lookNeed` the look-arounds of the look states in `ids`. -/
def State.Ok (nfa : NFA) (S : State) : Prop :=
  ∃ (b : StateBuilderNFA) (ids : List StateID), b.Closed ∧ b.prevNfaStateId = StateID.ZERO ∧
    (∀ x ∈ ids, x.asUsize < nfa.states.size) ∧ ids.Nodup ∧ (∀ x ∈ ids, nfa.isCaptureState x = false) ∧
    S = (ids.foldl StateBuilderNFA.addNfaStateId b).toState ∧
    ∀ l, S.lookNeed.contains l = true ↔ ∃ x ∈ ids, ∃ n, nfa.state x = .look l n
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/RegexAutomata/Util/Determinize.lean:684-688"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (StateID PatternID)
open Leangrep.RegexSyntax.Hir (LookSet)
open Leangrep.RegexAutomata.Nfa.Thompson (NFA)
/-- A builder of the header of a state: room for the flags and `lookHave`, `lookNeed`, and, when it has pattern
IDs, a count slot and the IDs (every one four bytes). -/
def StateBuilderMatches.Wf (b : StateBuilderMatches) : Prop :=
  9 ≤ b.bytes.size ∧ (ReprSlice.hasPatternIds b.bytes = false → b.bytes.size = 9) ∧
    (ReprSlice.hasPatternIds b.bytes = true → 17 ≤ b.bytes.size ∧ (b.bytes.size - 13) % 4 = 0)
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/RegexAutomata/Util/Determinize.lean:903-905"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (StateID PatternID )
open Leangrep.RegexSyntax.Hir (LookSet)
open Leangrep.RegexAutomata.Nfa.Thompson (NFA)
open Leangrep.RegexAutomata.Util (SparseSet )
/-- Two byte strings of one size that agree on the flag byte and on everything from byte 9 on (what builders
keep when they rewrite `lookHave` and `lookNeed`, bytes 1 to 8). -/
def Agree (r1 r2 : ByteArray) : Prop := r1.size = r2.size ∧ ∀ i, (i = 0 ∨ 9 ≤ i) → r1[i]! = r2[i]!
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/RegexAutomata/Util/Determinize.lean:1821-1823"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (StateID PatternID )
open Leangrep.RegexSyntax.Hir (LookSet)
open Leangrep.RegexAutomata.Nfa.Thompson (NFA)
open Leangrep.RegexAutomata.Util (SparseSet )
open Leangrep.RegexAutomata.Util.Look (LookMatcher)
/-- Two headers: `r'` keeps bytes 1 to 8 of `r`, the flag bits 4 and 8 (`&&& 12`) of byte 0, and is not shorter. -/
def Hdr (r r' : ByteArray) : Prop :=
  9 ≤ r.size ∧ r.size ≤ r'.size ∧ (∀ i, 1 ≤ i → i < 9 → r'[i]! = r[i]!) ∧ r'[0]! &&& (12 : UInt8) = r[0]! &&& 12
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/RegexAutomata/Util/Determinize.lean:1899-1901"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (StateID PatternID )
open Leangrep.RegexSyntax.Hir (LookSet)
open Leangrep.RegexAutomata.Nfa.Thompson (NFA)
open Leangrep.RegexAutomata.Util (SparseSet )
open Leangrep.RegexAutomata.Util.Look (LookMatcher)
/-- What the loop keeps of the builder: its header, the flag bits 4 and 8 clear, `lookHave` as given, `lookNeed` empty. -/
def MInv (b : StateBuilderMatches) (lh : LookSet) : Prop :=
  b.Wf ∧ b.bytes[0]! &&& 12 = 0 ∧ ReprSlice.lookHave b.bytes = lh ∧ (ReprSlice.lookNeed b.bytes).isEmpty = true
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/RegexAutomata/Util/Determinize.lean:2290-2304"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (StateID PatternID )
open Leangrep.RegexSyntax.Hir (LookSet)
open Leangrep.RegexAutomata.Nfa.Thompson (NFA)
open Leangrep.RegexAutomata.Util (SparseSet )
open Leangrep.RegexAutomata.Util.SparseSet (members)
/-- What the DFA's epsilon closure keeps while it runs (a depth-first search from `sid`): `ns` is the old
members `V0` followed by states reached from `sid` by `EpsStepL` steps that avoid `V0`; the states waiting on the
stack are `P`; every step from a new member lands in `ns` or on the stack; and everything `sid` reaches (avoiding
`V0`) is in `ns` or reached from the stack. After lean-regex's `UpperInv` and `LowerInvStep`
(`correctness/RegexCorrectness/VM/EpsilonClosure/Lemmas.lean`), as `ClosureInv` of P20.15 is, with `EpsStepL`. -/
structure ClosureInvL (nfa : NFA) (lookHave : LookSet) (cap : Nat) (V0 : List StateID)
    (sid : StateID) (ns : SparseSet) (P : List StateID) : Prop where
  wf : ns.Wf cap
  pre : ∃ new, members ns = V0 ++ new
  sound : ∀ x ∈ members ns, x ∉ V0 → nfa.EpsReachL lookHave (· ∈ V0) sid x
  pend_lt : ∀ p ∈ P, p.asUsize < cap
  pend : ∀ p ∈ P, p ∈ members ns ∨ nfa.EpsReachL lookHave (· ∈ V0) sid p
  closed : ∀ x ∈ members ns, x ∉ V0 → ∀ y, nfa.EpsStepL lookHave x y → y ∈ members ns ∨ y ∈ P
  complete : ∀ r, nfa.EpsReachL lookHave (· ∈ V0) sid r →
    r ∈ members ns ∨ ∃ p ∈ P, nfa.EpsReachL lookHave (· ∈ V0) p r
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/RegexAutomata/Util/Determinize.lean:3683-3685"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (StateID PatternID )
open Leangrep.RegexSyntax.Hir (LookSet)
open Leangrep.RegexAutomata.Nfa.Thompson (NFA)
open Leangrep.RegexAutomata.Util (SparseSet )
/-- The loop's starting builder: `MInv`, nine bytes, the flag byte clear. -/
def ZInv (b : StateBuilderMatches) (lh : LookSet) : Prop :=
  MInv b lh ∧ b.bytes.size = 9 ∧ b.bytes[0]! = 0
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/RegexAutomata/Util/Determinize.lean:6316-6317"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (StateID PatternID )
open Leangrep.RegexSyntax.Hir (LookSet)
open Leangrep.RegexAutomata.Nfa.Thompson (NFA)
open Leangrep.RegexAutomata.Util (SparseSet )
-- (open dropped: names nothing in the Challenge)
open Leangrep.RegexSyntax.Hir (Look)
/-- bit `k` of a 32-bit word. -/
def tb (x : UInt32) (k : Nat) : Bool := x.toNat.testBit k
end Determinize
end Util
end RegexAutomata
end Leangrep
end
