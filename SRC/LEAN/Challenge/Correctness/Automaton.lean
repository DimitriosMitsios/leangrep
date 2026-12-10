import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Automaton
import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Packed_RabinKarp
import Challenge.Definitions.PROOF_LeangrepProofs_AhoCorasick_Automaton
import Challenge.Definitions.SPEC_LeangrepSpec_Defs_AhoCorasick_Packed_RabinKarp

-- statement from "PROOF/LeangrepProofs/AhoCorasick/Automaton.lean:385-410"
section
namespace Leangrep
namespace AhoCorasick
open Packed
/-- For any Aho-Corasick automaton that meets the search contract `Sem` for non-empty needles, the unanchored forward search from `start` returns `m` exactly when `m` is the leftmost-first match ending by `min stop hay.size`: the smallest start at or after `start`, then the smallest needle index. -/
theorem tryFindFwd_spec {A : Type} [Automaton A] (aut : A) (pats : Array ByteArray)
    (Lab : Nat → ByteArray → Nat → Nat → Prop) (sem : Sem aut pats Lab)
    (hne : ∀ i, i < pats.size → 0 < pats[i]!.size) (hay : ByteArray) (start stop : Nat) (m : Match) :
    tryFindFwd aut hay false start stop = some m ↔
      IsLeftmostFirst pats hay start (min stop hay.size) m := sorry
end AhoCorasick
end Leangrep
end
