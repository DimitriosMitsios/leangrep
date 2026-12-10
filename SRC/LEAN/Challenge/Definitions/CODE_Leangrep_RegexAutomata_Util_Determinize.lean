import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Nfa_Thompson_Nfa
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Determinize_State
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Look
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Primitives
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_SparseSet
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Start
import Challenge.Definitions.CODE_Leangrep_RegexSyntax_Hir
import Challenge.Definitions.CODE_Leangrep_RegexSyntax_Unicode

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize.lean:34-44"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (StateID )
open RegexSyntax.Hir (Look LookSet)
open Nfa.Thompson (NFA)
open Util.Start (Start)
/-- The determinizer's scratch stack, Rust's `Vec<StateID>`: the elements, and the capacity the
`Vec` would have after the pushes and extends so far, which only the lazy DFA reads. A `Vec`
grows when it is full (`RawVec::grow_amortized`): to twice its capacity or what is needed if
more, and at least `MIN_NON_ZERO_CAP`, 4 for 4-byte elements. `push` reserves one; `extend` of
an iterator of known length (the one `epsilon_closure` extends with is `TrustedLen`) reserves
its length. Neither shrinks: the capacity of a cleared or emptied `Vec` stays. -/
structure Stack where
  items : Array StateID := #[]
  /-- `Vec::capacity`. -/
  cap : Nat := 0
  deriving Inhabited
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize.lean:67-68"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (StateID )
open RegexSyntax.Hir (Look LookSet)
open Nfa.Thompson (NFA)
open Util.Start (Start)
namespace Stack
/-- `Vec::pop` (the last element is read by the caller): the capacity stays. -/
def pop (self : Stack) : Stack := { self with items := self.items.pop }
end Stack
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize.lean:105-125"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (StateID )
open RegexSyntax.Hir (Look LookSet)
open Nfa.Thompson (NFA)
open Util.Start (Start)
/-- `add_nfa_states`: add the NFA states of `set` that a DFA state must remember, in the
set's order, and the assertions its look states need. Capture states are left out. A state
that needs no assertion forgets the ones it has. -/
def addNfaStates (nfa : NFA) (set : SparseSet) (builder : StateBuilderNFA) :
    StateBuilderNFA := Id.run do
  let mut builder := builder
  for nfaId in set.iter do
    match nfa.state nfaId with
    | .byteRange .. | .sparse .. => builder := builder.addNfaStateId nfaId
    | .look look _ =>
      builder := builder.addNfaStateId nfaId
      builder := builder.setLookNeed (·.insert look)
    -- Unions are kept: `(?:\b|%)+` on `z%` needs them (Rust's comment, `mod.rs:505-550`).
    | .union .. | .binaryUnion .. => builder := builder.addNfaStateId nfaId
    | .capture .. => pure ()
    | .fail => builder := builder.addNfaStateId nfaId
    -- Kept so that `next` sees the match, one unit later.
    | .match _ => builder := builder.addNfaStateId nfaId
  if builder.lookNeed.isEmpty then
    builder := builder.setLookHave fun _ => LookSet.empty
  return builder
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize.lean:214-256"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (StateID )
open RegexSyntax.Hir (Look LookSet)
open Nfa.Thompson (NFA)
open Util.Start (Start)
/-- `set_lookbehind_from_start`: the look-behind facts a start configuration makes true. -/
def setLookbehindFromStart (nfa : NFA) (start : Start) (builder : StateBuilderMatches) :
    StateBuilderMatches := Id.run do
  let rev := nfa.isReverse
  let lineterm := nfa.lookMatcher.getLineTerminator
  let lookset := nfa.lookSetAny
  let halfWord (b : StateBuilderMatches) :=
    b.setLookHave (·.insert .wordStartHalfAscii |>.insert .wordStartHalfUnicode)
  let mut builder := builder
  match start with
  | .nonWordByte =>
    if lookset.containsWord then builder := halfWord builder
  | .wordByte =>
    if lookset.containsWord then builder := builder.setIsFromWord
  | .text =>
    if lookset.containsAnchorHaystack then
      builder := builder.setLookHave (·.insert .start)
    if lookset.containsAnchorLine then
      builder := builder.setLookHave (·.insert .startLF |>.insert .startCRLF)
    if lookset.containsWord then builder := halfWord builder
  | .lineLF =>
    if rev then
      if lookset.containsAnchorCrlf then builder := builder.setIsHalfCrlf
      if lookset.containsAnchorLine then builder := builder.setLookHave (·.insert .startLF)
    else
      if lookset.containsAnchorLine then builder := builder.setLookHave (·.insert .startCRLF)
    if lookset.containsAnchorLine && lineterm == '\n'.toUInt8 then
      builder := builder.setLookHave (·.insert .startLF)
    if lookset.containsWord then builder := halfWord builder
  | .lineCR =>
    if lookset.containsAnchorCrlf then
      if rev then builder := builder.setLookHave (·.insert .startCRLF)
      else builder := builder.setIsHalfCrlf
    if lookset.containsAnchorLine && lineterm == '\r'.toUInt8 then
      builder := builder.setLookHave (·.insert .startLF)
    if lookset.containsWord then builder := halfWord builder
  | .customLineTerminator =>
    if lookset.containsAnchorLine then builder := builder.setLookHave (·.insert .startLF)
    -- A line terminator that is a word byte starts as `WordByte` would.
    if lookset.containsWord then
      if RegexSyntax.isWordByte lineterm then builder := builder.setIsFromWord
      else builder := halfWord builder
  return builder
end Determinize
end Util
end RegexAutomata
end Leangrep
end
