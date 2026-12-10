import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Nfa_Thompson_Nfa
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Determinize
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Determinize_State
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Primitives
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_SparseSet
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Start
import Challenge.Definitions.CODE_Leangrep_RegexSyntax_Hir
import Challenge.Definitions.PROOF_LeangrepProofs_RegexAutomata_Nfa_Thompson_PikeVM
import Challenge.Definitions.PROOF_LeangrepProofs_RegexAutomata_Util_Determinize

-- statement from "PROOF/LeangrepProofs/RegexAutomata/Util/Determinize.lean:2271-2275"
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
/-- In the lazy DFA's epsilon-closure reasoning, a chain of epsilon steps that avoids the set of states `S` never starts in `S`: if such a chain leads from state `a` to state `c`, then `a` is not in `S`. -/
theorem _root_.Leangrep.RegexAutomata.Nfa.Thompson.NFA.EpsReachL.not_src {nfa : NFA} {lookHave : LookSet} {S : StateID → Prop}
    {a c : StateID} (h : NFA.EpsReachL nfa lookHave S a c) : ¬ S a := sorry
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexAutomata/Util/Determinize.lean:917-918"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (StateID PatternID )
open Leangrep.RegexSyntax.Hir (LookSet)
open Leangrep.RegexAutomata.Nfa.Thompson (NFA)
open Leangrep.RegexAutomata.Util (SparseSet )
/-- Two encoded DFA states that agree (same size, same flag byte 0, same bytes from position 9 on) have the same "previous byte was a word byte" flag. -/
theorem Agree.isFromWord {r1 r2 : ByteArray} (h : Agree r1 r2) : ReprSlice.isFromWord r1 = ReprSlice.isFromWord r2 := sorry
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexAutomata/Util/Determinize.lean:919-920"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (StateID PatternID )
open Leangrep.RegexSyntax.Hir (LookSet)
open Leangrep.RegexAutomata.Nfa.Thompson (NFA)
open Leangrep.RegexAutomata.Util (SparseSet )
/-- Two encoded DFA states that agree (same size, same flag byte 0, same bytes from position 9 on) have the same "previous byte was half of a CRLF" flag. -/
theorem Agree.isHalfCrlf {r1 r2 : ByteArray} (h : Agree r1 r2) : ReprSlice.isHalfCrlf r1 = ReprSlice.isHalfCrlf r2 := sorry
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexAutomata/Util/Determinize.lean:908-908"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (StateID PatternID )
open Leangrep.RegexSyntax.Hir (LookSet)
open Leangrep.RegexAutomata.Nfa.Thompson (NFA)
open Leangrep.RegexAutomata.Util (SparseSet )
/-- The agreement relation between two encoded DFA states (same size, same flag byte 0, same bytes from position 9 on) is symmetric. -/
theorem Agree.symm {r1 r2 : ByteArray} (h : Agree r1 r2) : Agree r2 r1 := sorry
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexAutomata/Util/Determinize.lean:2306-2316"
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
/-- The loop invariant of the lazy DFA's epsilon-closure computation depends only on which states are pending, not on their order or repetition: if it holds for the pending list `P`, it holds for any list `P'` with the same members. -/
theorem ClosureInvL.congr {nfa : NFA} {lookHave : LookSet} {cap : Nat} {V0 : List StateID}
    {sid : StateID} {ns : SparseSet} {P P' : List StateID}
    (h : ClosureInvL nfa lookHave cap V0 sid ns P) (hPP : ∀ p, p ∈ P ↔ p ∈ P') :
    ClosureInvL nfa lookHave cap V0 sid ns P' := sorry
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexAutomata/Util/Determinize.lean:1825-1825"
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
/-- An encoded DFA state header of at least 9 bytes is related to itself by `Hdr` (the relation saying a later header keeps bytes 1 to 8 and flag bits 4 and 8 of an earlier one and is not shorter). -/
theorem Hdr.refl (r : ByteArray) (h : 9 ≤ r.size) : Hdr r r := sorry
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexAutomata/Util/Determinize.lean:2445-2445"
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
/-- Popping the epsilon-closure stack removes exactly the last element of its array of NFA states. -/
theorem Stack.pop_items (s : Stack) : s.pop.items = s.items.pop := sorry
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexAutomata/Util/Determinize.lean:3699-3699"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (StateID PatternID )
open Leangrep.RegexSyntax.Hir (LookSet)
open Leangrep.RegexAutomata.Nfa.Thompson (NFA)
open Leangrep.RegexAutomata.Util (SparseSet )
/-- The starting-builder invariant `ZInv` of the DFA state builder can be restated with an equal look-around set: if it holds for `lh` and `lh = lh'`, it holds for `lh'`. -/
theorem ZInv_cast {b : StateBuilderMatches} {lh lh' : LookSet} (e : lh = lh') (h : ZInv b lh) : ZInv b lh' := sorry
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexAutomata/Util/Determinize.lean:1497-1583"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (StateID PatternID )
open Leangrep.RegexSyntax.Hir (LookSet)
open Leangrep.RegexAutomata.Nfa.Thompson (NFA)
open Leangrep.RegexAutomata.Util (SparseSet )
/-- If the NFA has at most `StateID.LIMIT` states, the set is well formed for it, and the builder is closed with no previous NFA state and nothing in its look-need set, `addNfaStates` gives a well-formed DFA state whose NFA states are the set's non-capture states in order, with the builder's match, word and CRLF flags and match pattern IDs; its look-have set is the builder's, or empty when its look-need set is empty. -/
theorem addNfaStates_spec (nfa : NFA) (set : SparseSet) (b : StateBuilderNFA)
    (hsz : nfa.states.size ≤ StateID.LIMIT) (hset : set.Wf nfa.states.size)
    (hb : b.Closed) (hprev : b.prevNfaStateId = StateID.ZERO) (hneed : b.lookNeed = LookSet.empty) :
    (addNfaStates nfa set b).toState.Ok nfa ∧
    (addNfaStates nfa set b).toState.decode.ids =
      (SparseSet.members set).filter (fun q => nfa.isCaptureState q = false) ∧
    (addNfaStates nfa set b).toState.isMatch = ReprSlice.isMatch b.repr ∧
    (addNfaStates nfa set b).toState.isFromWord = ReprSlice.isFromWord b.repr ∧
    (addNfaStates nfa set b).toState.isHalfCrlf = ReprSlice.isHalfCrlf b.repr ∧
    (addNfaStates nfa set b).toState.matchPatternIds = b.toState.matchPatternIds ∧
    (addNfaStates nfa set b).toState.lookHave =
      (if (addNfaStates nfa set b).toState.lookNeed.isEmpty then LookSet.empty else b.toState.lookHave) := sorry
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexAutomata/Util/Determinize.lean:7281-7281"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (StateID PatternID )
open Leangrep.RegexSyntax.Hir (LookSet)
open Leangrep.RegexAutomata.Nfa.Thompson (NFA)
open Leangrep.RegexAutomata.Util (SparseSet )
open Leangrep.RegexAutomata.Util.Start (Start )
open Leangrep.RegexSyntax.Hir (Look)
/-- Clearing the default (empty) sparse set of NFA states gives the default sparse set back. -/
theorem clear_default : (default : SparseSet).clear = default := sorry
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexAutomata/Util/Determinize.lean:7279-7279"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (StateID PatternID )
open Leangrep.RegexSyntax.Hir (LookSet)
open Leangrep.RegexAutomata.Nfa.Thompson (NFA)
open Leangrep.RegexAutomata.Util (SparseSet )
open Leangrep.RegexAutomata.Util.Start (Start )
open Leangrep.RegexSyntax.Hir (Look)
/-- The default sparse set of NFA states is empty. -/
theorem isEmpty_default : (default : SparseSet).isEmpty = true := sorry
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexAutomata/Util/Determinize.lean:951-953"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (StateID PatternID )
open Leangrep.RegexSyntax.Hir (LookSet)
open Leangrep.RegexAutomata.Nfa.Thompson (NFA)
open Leangrep.RegexAutomata.Util (SparseSet )
/-- Appending a 32-bit number (four bytes) to a non-empty encoded DFA state does not change its match flag. -/
theorem isMatch_writeU32 (r : ByteArray) (n : UInt32) (h : 0 < r.size) :
    ReprSlice.isMatch (writeU32 r n) = ReprSlice.isMatch r := sorry
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexAutomata/Util/Determinize.lean:5501-5508"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (StateID PatternID )
open Leangrep.RegexSyntax.Hir (LookSet)
open Leangrep.RegexAutomata.Nfa.Thompson (NFA)
open Leangrep.RegexAutomata.Util (SparseSet )
open Leangrep.RegexAutomata.Util.Start (Start )
/-- Setting the look-behind facts that a start configuration makes true (`setLookbehindFromStart`) keeps a well-formed DFA state builder well formed (a header of at least 9 bytes and a correctly sized pattern-ID area). -/
theorem setLookbehindFromStart_wf (nfa : NFA) (start : Start) (b : StateBuilderMatches) (h : b.Wf) :
    (setLookbehindFromStart nfa start b).Wf := sorry
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexAutomata/Util/Determinize.lean:6335-6337"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (StateID PatternID )
open Leangrep.RegexSyntax.Hir (LookSet)
open Leangrep.RegexAutomata.Nfa.Thompson (NFA)
open Leangrep.RegexAutomata.Util (SparseSet )
open Leangrep.RegexAutomata.Util.Start (Start )
open Leangrep.RegexSyntax.Hir (Look)
/-- Bit `k` of a 32-bit number is 0 whenever `k` is 32 or more. -/
theorem tb_big (x : UInt32) (k : Nat) (hk : 32 ≤ k) : tb x k = false := sorry
end Determinize
end Util
end RegexAutomata
end Leangrep
end
