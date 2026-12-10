import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Nfa_Thompson_Builder
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Nfa_Thompson_LiteralTrie
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Nfa_Thompson_Nfa
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Primitives
import Challenge.Definitions.CODE_Leangrep_RegexSyntax_Hir

-- copied from "PROOF/LeangrepProofs/RegexAutomata/Nfa/Thompson/Builder.lean:47-57"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open Leangrep.RegexSyntax Leangrep.RegexSyntax.Hir
open Leangrep.RegexAutomata.Util.Look (LookMatcher)
namespace Builder
/-- The states a builder state moves to (the stored `next` of a state not yet patched included). -/
def State.succs : Builder.State → List StateID
  | .empty next => [next]
  | .byteRange t => [t.next]
  | .sparse ts => ts.toList.map (·.next)
  | .look _ next => [next]
  | .captureStart _ _ next => [next]
  | .captureEnd _ _ next => [next]
  | .union alts => alts.toList
  | .unionReverse alts => alts.toList
  | .fail | .match _ => []
end Builder
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/RegexAutomata/Nfa/Thompson/Builder.lean:106-116"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open Leangrep.RegexSyntax Leangrep.RegexSyntax.Hir
open Leangrep.RegexAutomata.Util.Look (LookMatcher)
namespace Builder
/-- What `Builder.patch` does to the state it patches: set its `next`, or add an alternate. A
match, fail or sparse state is left alone (`patch` panics on a sparse one). -/
def patchState (t : StateID) : Builder.State → Builder.State
  | .empty _ => .empty t
  | .byteRange trans => .byteRange { trans with next := t }
  | .look lk _ => .look lk t
  | .union alts => .union (alts.push t)
  | .unionReverse alts => .unionReverse (alts.push t)
  | .captureStart pid gi _ => .captureStart pid gi t
  | .captureEnd pid gi _ => .captureEnd pid gi t
  | st => st
end Builder
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/RegexAutomata/Nfa/Thompson/Builder.lean:118-120"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open Leangrep.RegexSyntax Leangrep.RegexSyntax.Hir
open Leangrep.RegexAutomata.Util.Look (LookMatcher)
namespace Builder
/-- The states after `patch f t`. -/
def patchAt (sts : Array Builder.State) (f t : StateID) : Array Builder.State :=
  sts.modify f.asUsize (patchState t)
end Builder
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/RegexAutomata/Nfa/Thompson/Builder.lean:192-193"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open Leangrep.RegexSyntax Leangrep.RegexSyntax.Hir
open Leangrep.RegexAutomata.Util.Look (LookMatcher)
namespace Builder
/-- The states `lo ≤ u < hi`. -/
def InRange (lo hi : Nat) (sid : StateID) : Prop := lo ≤ sid.asUsize ∧ sid.asUsize < hi
end Builder
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/RegexAutomata/Nfa/Thompson/Builder.lean:1521-1525"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open Leangrep.RegexSyntax Leangrep.RegexSyntax.Hir
open Leangrep.RegexAutomata.Util.Look (LookMatcher)
/-- `z` is reached from `x` through `goto` states: `empty` and unions of one alternate. -/
inductive Builder.GotoPath (sts : Array Builder.State) : StateID → StateID → Prop
  | refl (x : StateID) : Builder.GotoPath sts x x
  | step (x y z : StateID) (h : (sts[x.asUsize]?).bind Builder.State.goto = some y)
      (h2 : Builder.GotoPath sts y z) : Builder.GotoPath sts x z
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/RegexAutomata/Nfa/Thompson/Builder.lean:3109-3114"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open Leangrep.RegexSyntax Leangrep.RegexSyntax.Hir
open Leangrep.RegexAutomata.Util.Look (LookMatcher)
/-- A run of the compiler from `s` to `s'` keeps the pattern frame: `patternId` and `startPatterns` are the
same, and no `match` state is new (every `match` state of `s'` was already in `s`, at the same place). -/
def Builder.Pre (s s' : Builder) : Prop :=
  s'.patternId = s.patternId ∧ s'.startPatterns = s.startPatterns ∧
    ∀ (u : Nat) (pid : PatternID), s'.states[u]? = some (Builder.State.match pid) →
      s.states[u]? = some (Builder.State.match pid)
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/RegexAutomata/Nfa/Thompson/Builder.lean:3123-3127"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open Leangrep.RegexSyntax Leangrep.RegexSyntax.Hir
open Leangrep.RegexAutomata.Util.Look (LookMatcher)
namespace Builder
/-- A relation on builders that is reflexive and transitive: the closure lemmas below hold for any
such `P` (`Pre` here; P20.13t's size bound is another). -/
structure RT (P : Builder → Builder → Prop) : Prop where
  refl : ∀ s, P s s
  trans : ∀ {a b c : Builder}, P a b → P b c → P a c
end Builder
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/RegexAutomata/Nfa/Thompson/Builder.lean:3331-3336"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open Leangrep.RegexSyntax Leangrep.RegexSyntax.Hir
open Leangrep.RegexAutomata.Util.Look (LookMatcher)
/-- `x` reaches `z` through `goto` states that all lie in `P` (every state of the path but `z` has a `goto`,
and `z` is in `P` too): the path of `Builder.GotoPath` kept inside a region. -/
inductive Builder.GotoPathIn (sts : Array Builder.State) (P : StateID → Prop) : StateID → StateID → Prop
  | refl (x : StateID) (hx : P x) : Builder.GotoPathIn sts P x x
  | step (x y z : StateID) (hx : P x) (h : (sts[x.asUsize]?).bind Builder.State.goto = some y)
      (h2 : Builder.GotoPathIn sts P y z) : Builder.GotoPathIn sts P x z
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/RegexAutomata/Nfa/Thompson/Builder.lean:3338-3345"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open Leangrep.RegexSyntax Leangrep.RegexSyntax.Hir
open Leangrep.RegexAutomata.Util.Look (LookMatcher)
/-- The `goto` chains of the states `lo ≤ u < hi` of `sts` end inside that range or leave it: from every state of
the range, a path of `goto` steps through the range reaches a state with no `goto`, or one whose `goto` goes out of
the range. (`Builder.GotoEnds` for the whole array is the case `lo = 0`, `hi = sts.size` and `Builder.Closed`:
`Builder.GotoEnds_of_ends`.) `goto` is a function, so a state that reaches such an end is on no cycle. -/
def Builder.GotoEndsIn (sts : Array Builder.State) (lo hi : Nat) : Prop :=
  ∀ x : StateID, Builder.InRange lo hi x → ∃ z, Builder.GotoPathIn sts (Builder.InRange lo hi) x z ∧
    ((sts[z.asUsize]?).bind Builder.State.goto = none ∨
      ∃ y, (sts[z.asUsize]?).bind Builder.State.goto = some y ∧ ¬ Builder.InRange lo hi y)
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/RegexAutomata/Nfa/Thompson/Builder.lean:3394-3396"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open Leangrep.RegexSyntax Leangrep.RegexSyntax.Hir
open Leangrep.RegexAutomata.Util.Look (LookMatcher)
namespace Builder
/-- The `goto` successor of a state (`none`: no `goto`, or no such state). -/
abbrev gotoAt (W : Array Builder.State) (u : StateID) : Option StateID :=
  (W[u.asUsize]?).bind Builder.State.goto
end Builder
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/RegexAutomata/Nfa/Thompson/Builder.lean:3398-3401"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open Leangrep.RegexSyntax Leangrep.RegexSyntax.Hir
open Leangrep.RegexAutomata.Util.Look (LookMatcher)
namespace Builder
/-- The chain from `x` ends inside the range, or leaves it. -/
def GotoReach (W : Array Builder.State) (lo hi : Nat) (x : StateID) : Prop :=
  ∃ z, GotoPathIn W (InRange lo hi) x z ∧
    (gotoAt W z = none ∨ ∃ y, gotoAt W z = some y ∧ ¬ InRange lo hi y)
end Builder
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/RegexAutomata/Nfa/Thompson/Builder.lean:3568-3580"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open Leangrep.RegexSyntax Leangrep.RegexSyntax.Hir
open Leangrep.RegexAutomata.Util.Look (LookMatcher)
namespace Builder
/-- What a fragment's compilation promises about the states, without the language of `Builder.Compiled`: the
states below were kept, the builder kept its direction, and the range holds the fragment (`Builder.Frag`'s
fields but `sem`). -/
structure Skel (s s' : Builder) (r : ThompsonRef) : Prop where
  grows : s.states.size ≤ s'.states.size
  frame : ∀ u, u < s.states.size → s'.states[u]? = s.states[u]?
  reverse_eq : s'.reverse = s.reverse
  start_mem : InRange s.states.size s'.states.size r.start
  end_mem : InRange s.states.size s'.states.size r.end
  end_not_sparse : ∀ ts, s'.states[r.end.asUsize]? ≠ some (.sparse ts)
  closed : ∀ (t : StateID) (u : Nat), s.states.size ≤ u → u < s'.states.size → ∀ st,
    (patchAt s'.states r.end t)[u]? = some st → ∀ n ∈ st.succs,
      InRange s.states.size s'.states.size n ∨ n = t
end Builder
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/RegexAutomata/Nfa/Thompson/Builder.lean:3587-3590"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open Leangrep.RegexSyntax Leangrep.RegexSyntax.Hir
open Leangrep.RegexAutomata.Util.Look (LookMatcher)
namespace Builder
/-- The array's state at `u` is a union (forward or reverse) with exactly `k` alternates. -/
def UnionN (W : Array Builder.State) (u k : Nat) : Prop :=
  (∃ alts : Array StateID, W[u]? = some (.union alts) ∧ alts.size = k) ∨
  (∃ alts : Array StateID, W[u]? = some (.unionReverse alts) ∧ alts.size = k)
end Builder
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/RegexAutomata/Nfa/Thompson/Builder.lean:3663-3666"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open Leangrep.RegexSyntax Leangrep.RegexSyntax.Hir
open Leangrep.RegexAutomata.Util.Look (LookMatcher)
namespace Builder
/-- A fragment's edges (with its `end` patched to `t`) stay in its range, go to `t`, or go to the state `E`. -/
def GCl (E : StateID) (sts : Array Builder.State) (r : ThompsonRef) (lo hi : Nat) : Prop :=
  ∀ (t : StateID) (u : Nat), lo ≤ u → u < hi → ∀ st, (patchAt sts r.end t)[u]? = some st →
    ∀ n ∈ st.succs, InRange lo hi n ∨ n = t ∨ n = E
end Builder
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end
