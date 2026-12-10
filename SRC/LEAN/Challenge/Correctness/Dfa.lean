import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Automaton
import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Dfa
import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Nfa_Noncontiguous
import Challenge.Definitions.PROOF_LeangrepProofs_AhoCorasick_Automaton
import Challenge.Definitions.PROOF_LeangrepProofs_AhoCorasick_Dfa

-- statement from "PROOF/LeangrepProofs/AhoCorasick/Dfa.lean:559-569"
section
namespace Leangrep
namespace AhoCorasick
open Packed Nfa.Noncontiguous
open Leangrep.RegexAutomata.Util.Alphabet (ByteClasses)
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem DFA.fromNoncontiguous_sem (pats : Array ByteArray) (hpos : 0 < pats.size)
    (hne : ∀ i, i < pats.size → 0 < pats[i]!.size) :
    Sem (DFA.fromNoncontiguous (NFA.new pats)) pats (DFA.Lab (NFA.new pats)) := sorry
end AhoCorasick
end Leangrep
end
