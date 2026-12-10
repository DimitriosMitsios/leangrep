import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Automaton
import Challenge.Definitions.SPEC_LeangrepSpec_Defs_AhoCorasick_Packed_RabinKarp

-- copied from "PROOF/LeangrepProofs/AhoCorasick/Automaton.lean:27-30"
section
namespace Leangrep
namespace AhoCorasick
open Packed
/-- Needle `i` is live: no earlier needle is a proper prefix of it. The automaton holds only the live
needles: under leftmost-first semantics another one can never be the match. -/
def Live (pats : Array ByteArray) (i : Nat) : Prop :=
  ∀ j, j < i → pats[j]!.size < pats[i]!.size → ¬ Occurs pats[j]! pats[i]! 0 pats[i]!.size
end AhoCorasick
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/AhoCorasick/Automaton.lean:32-35"
section
namespace Leangrep
namespace AhoCorasick
open Packed
/-- `buf[lo:hi]` is in the trie: it is a prefix of a live needle. -/
def InT (pats : Array ByteArray) (buf : ByteArray) (lo hi : Nat) : Prop :=
  ∃ i, i < pats.size ∧ Live pats i ∧ hi - lo ≤ pats[i]!.size ∧
    ∀ x, x < hi - lo → buf[lo + x]! = pats[i]![x]!
end AhoCorasick
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/AhoCorasick/Automaton.lean:37-39"
section
namespace Leangrep
namespace AhoCorasick
open Packed
/-- No needle occurs in `buf[lo:hi]` starting before `k`. -/
def NoOccBefore (pats : Array ByteArray) (buf : ByteArray) (lo k hi : Nat) : Prop :=
  ∀ i p, i < pats.size → lo ≤ p → p < k → ¬ Occurs pats[i]! buf p hi
end AhoCorasick
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/AhoCorasick/Automaton.lean:41-76"
section
namespace Leangrep
namespace AhoCorasick
open Packed
/-- What the search needs of an automaton for the needles `pats`. `Lab s buf lo hi`: state `s` is the
state of the string `buf[lo:hi]`. -/
structure Sem {A : Type} [Automaton A] (aut : A) (pats : Array ByteArray)
    (Lab : Nat → ByteArray → Nat → Nat → Prop) : Prop where
  /-- The unanchored start state is the state of the empty string. -/
  start : ∀ buf lo, Lab (Automaton.startState aut false) buf lo lo
  /-- A labelled state is not the dead state. -/
  alive : ∀ s buf lo hi, Lab s buf lo hi → Automaton.isDead aut s = false
  /-- A labelled state is special exactly when it is a match state. -/
  special : ∀ s buf lo hi, Lab s buf lo hi → Automaton.isSpecial aut s = Automaton.isMatch aut s
  /-- The transition. `k` is where the longest suffix of `buf[lo:hi+1]` that is in the trie starts:
  no string of the trie that ends at `hi + 1` starts before it. -/
  next : ∀ s buf lo hi, Lab s buf lo hi → lo ≤ hi → hi < buf.size →
    ∃ k, lo ≤ k ∧ k ≤ hi + 1 ∧
      (∀ j, lo ≤ j → j < k → ¬ InT pats buf j (hi + 1)) ∧
      (NoOccBefore pats buf lo k hi →
        Lab (Automaton.nextState aut false s buf[hi]!) buf k (hi + 1)) ∧
      (¬ NoOccBefore pats buf lo k hi →
        Automaton.isSpecial aut (Automaton.nextState aut false s buf[hi]!) = true ∧
        Automaton.isDead aut (Automaton.nextState aut false s buf[hi]!) = true)
  /-- A match state: its first pattern ends the label, starts where no needle of the label starts
  before, is live, and is the least needle with those bytes. -/
  isMatch : ∀ s buf lo hi, Lab s buf lo hi → Automaton.isMatch aut s = true →
    ∃ c, lo ≤ c ∧ Automaton.matchPattern aut s 0 < pats.size ∧
      Live pats (Automaton.matchPattern aut s 0) ∧
      Automaton.patternLen aut (Automaton.matchPattern aut s 0) =
        pats[Automaton.matchPattern aut s 0]!.size ∧
      c + pats[Automaton.matchPattern aut s 0]!.size = hi ∧
      Occurs pats[Automaton.matchPattern aut s 0]! buf c hi ∧
      NoOccBefore pats buf lo c hi ∧
      ∀ i, i < Automaton.matchPattern aut s 0 →
        pats[i]!.size = pats[Automaton.matchPattern aut s 0]!.size → ¬ Occurs pats[i]! buf c hi
  /-- A state that is not a match state: no live needle ends the label where no needle starts before. -/
  notMatch : ∀ s buf lo hi, Lab s buf lo hi → Automaton.isMatch aut s = false →
    ∀ i c, i < pats.size → Live pats i → lo ≤ c → c + pats[i]!.size = hi →
      Occurs pats[i]! buf c hi → ¬ NoOccBefore pats buf lo c hi
end AhoCorasick
end Leangrep
end
