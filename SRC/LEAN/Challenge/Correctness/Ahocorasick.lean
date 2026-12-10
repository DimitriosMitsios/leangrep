import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Ahocorasick
import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Packed_RabinKarp
import Challenge.Definitions.SPEC_LeangrepSpec_Defs_AhoCorasick_Packed_RabinKarp

-- statement from "PROOF/LeangrepProofs/AhoCorasick/Ahocorasick.lean:21-30"
section
namespace Leangrep
namespace AhoCorasick
open Packed Nfa.Noncontiguous
/-- The search of either kind of Aho-Corasick automaton, built from at least one pattern and no empty pattern, returns a match exactly when it is the leftmost-first match ending within the search range: the smallest start, then the earliest pattern in the list. -/
theorem AhoCorasick.find_spec (kind : AhoCorasickKind) (pats : Array ByteArray) (hpos : 0 < pats.size)
    (hne : ∀ i, i < pats.size → 0 < pats[i]!.size) (hay : ByteArray) (start stop : Nat) (m : Match) :
    (AhoCorasick.new kind pats).find hay start stop = some m ↔
      IsLeftmostFirst pats hay start (min stop hay.size) m := sorry
end AhoCorasick
end Leangrep
end
