import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Automaton
import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Nfa_Noncontiguous
import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Util_Special
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Alphabet
import Challenge.Definitions.PROOF_LeangrepProofs_AhoCorasick_Automaton
import Challenge.Definitions.PROOF_LeangrepProofs_AhoCorasick_Nfa_Noncontiguous

-- statement from "PROOF/LeangrepProofs/AhoCorasick/Nfa/Noncontiguous.lean:4913-4915"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick Leangrep.AhoCorasick.Packed
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet ByteSet)
open Leangrep.RegexAutomata.Util.Alphabet.ByteSet
/-- If NFA `S` is NFA `N` with its states renumbered by `π` (with inverse `τ`), which keeps states 0 and 1 in place, then `τ` also maps state 1 to itself. -/
theorem Ren.τ1 {N S : NFA} {π τ : Nat → Nat} (R : Ren N S π τ) : τ 1 = 1 := sorry
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/AhoCorasick/Nfa/Noncontiguous.lean:666-670"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick Leangrep.AhoCorasick.Packed
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet ByteSet)
open Leangrep.RegexAutomata.Util.Alphabet.ByteSet
/-- The empty set of byte-class boundaries contains no byte. -/
theorem bs_empty_contains (c : UInt8) : ByteClassSet.empty.set.contains c = false := sorry
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/AhoCorasick/Nfa/Noncontiguous.lean:4941-4941"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick Leangrep.AhoCorasick.Packed
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet ByteSet)
open Leangrep.RegexAutomata.Util.Alphabet.ByteSet
/-- The default Aho-Corasick NFA state has dense-table offset 0. -/
theorem default_dense : (default : State).dense = 0 := sorry
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/AhoCorasick/Nfa/Noncontiguous.lean:662-662"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick Leangrep.AhoCorasick.Packed
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet ByteSet)
open Leangrep.RegexAutomata.Util.Alphabet.ByteSet
/-- A new, empty Aho-Corasick NFA state has dense-table offset 0. -/
theorem emptyState_dense : ({} : State).dense = 0 := sorry
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/AhoCorasick/Nfa/Noncontiguous.lean:661-661"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick Leangrep.AhoCorasick.Packed
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet ByteSet)
open Leangrep.RegexAutomata.Util.Alphabet.ByteSet
/-- A new, empty Aho-Corasick NFA state has no matches. -/
theorem emptyState_matches : ({} : State).«matches» = #[] := sorry
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/AhoCorasick/Nfa/Noncontiguous.lean:2036-2041"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick Leangrep.AhoCorasick.Packed
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet ByteSet)
open Leangrep.RegexAutomata.Util.Alphabet.ByteSet
/-- If the root state's transitions cover every byte, they still cover every byte after `loopMap` redirects the failing transitions to the state `uid`. -/
theorem loopMap_cov {uid : Nat} {sp : Array Transition} (hcov : ∀ b, ∃ t ∈ sp.toList, t.byte = b) :
    ∀ b, ∃ t ∈ (loopMap uid sp).toList, t.byte = b := sorry
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/AhoCorasick/Nfa/Noncontiguous.lean:5498-5506"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick Leangrep.AhoCorasick.Packed
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet ByteSet)
open Leangrep.RegexAutomata.Util.Alphabet.ByteSet
/-- For a non-empty list of needles, none of them empty, the noncontiguous Aho-Corasick NFA built by `NFA.new` meets the search contract `Sem`, so a search with it returns exactly the leftmost-first match (see `tryFindFwd_spec`). -/
theorem new_sem (pats : Array ByteArray) (hpos : 0 < pats.size)
    (hne : ∀ i, i < pats.size → 0 < pats[i]!.size) :
    Sem (NFA.new pats) pats (NFA.new pats).Lab := sorry
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/AhoCorasick/Nfa/Noncontiguous.lean:482-482"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick Leangrep.AhoCorasick.Packed
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet ByteSet)
open Leangrep.RegexAutomata.Util.Alphabet.ByteSet
/-- The initial NFA that trie construction starts from has a dense table with the single entry 0. -/
theorem nfa0_dense : nfa0.dense = #[0] := sorry
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/AhoCorasick/Nfa/Noncontiguous.lean:478-479"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick Leangrep.AhoCorasick.Packed
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet ByteSet)
open Leangrep.RegexAutomata.Util.Alphabet.ByteSet
/-- In the initial NFA that trie construction starts from, the unanchored start state is state 2 and the anchored start state is state 3. -/
theorem nfa0_special : nfa0.special.startUnanchoredId = 2 ∧ nfa0.special.startAnchoredId = 3 := sorry
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/AhoCorasick/Nfa/Noncontiguous.lean:474-476"
section
namespace Leangrep
namespace AhoCorasick
namespace Nfa
namespace Noncontiguous
open Leangrep.AhoCorasick Leangrep.AhoCorasick.Packed
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses ByteClassSet ByteSet)
open Leangrep.RegexAutomata.Util.Alphabet.ByteSet
/-- `NFA.trie` is computed as follows: build the trie of the needles from the initial four-state NFA and keep its byte classes, set up the anchored start state, add the unanchored start state's loop, then densify. -/
theorem trie_eq (pats : Array ByteArray) : NFA.trie pats =
    densify (addUnanchoredStartStateLoop (setAnchoredStartState
      { (buildTrie nfa0 pats).1 with byteClasses := (buildTrie nfa0 pats).2.byteClasses })) := sorry
end Noncontiguous
end Nfa
end AhoCorasick
end Leangrep
end
