import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Nfa_Noncontiguous
import Challenge.Definitions.PROOF_LeangrepProofs_AhoCorasick_Nfa_Noncontiguous

-- copied from "PROOF/LeangrepProofs/AhoCorasick/Dfa.lean:18-20"
section
namespace Leangrep
namespace AhoCorasick
open Nfa.Noncontiguous
/-- A state of the DFA is a state of the NFA it was built from, its ID times the stride. -/
def DFA.Lab (nfa : NFA) (s : Nat) (buf : ByteArray) (lo hi : Nat) : Prop :=
  ∃ s0, s = s0 * (1 <<< Nfa.Noncontiguous.stride2 nfa.byteClasses) ∧ nfa.Lab s0 buf lo hi
end AhoCorasick
end Leangrep
end
