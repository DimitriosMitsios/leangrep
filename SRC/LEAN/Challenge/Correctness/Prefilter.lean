import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Ahocorasick
import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Packed_RabinKarp
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Prefilter

-- statement from "PROOF/LeangrepProofs/RegexAutomata/Util/Prefilter.lean:1258-1266"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
/-- When leangrep builds a prefilter for many fixed texts from a Rabin-Karp searcher, the result is either that Rabin-Karp searcher without a skip table, or some Aho-Corasick automaton paired with that same Rabin-Karp searcher. -/
theorem Choice.fromRabinKarp_rolling_or_ac (rk : AhoCorasick.Packed.RabinKarp) (maxNeedleBytes maxDfaEntries : Nat) :
    Prefilter.Choice.fromRabinKarp rk maxNeedleBytes maxDfaEntries = .rabinKarp rk none ∨
    ∃ ac, Prefilter.Choice.fromRabinKarp rk maxNeedleBytes maxDfaEntries = .ahoCorasick ac rk := sorry
end Util
end RegexAutomata
end Leangrep
end
