import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Search
import Challenge.Definitions.PROOF_LeangrepProofs_RegexAutomata_Nfa_Thompson_Nfa
import Challenge.Definitions.SPEC_LeangrepSpec_Defs_RegexAutomata_Nfa_Thompson_Nfa

-- statement from "PROOF/LeangrepProofs/RegexAutomata/Nfa/Thompson/Nfa.lean:103-104"
section
namespace Leangrep
namespace RegexAutomata
namespace Input
/-- If a regex search input is well formed (its span ends by the haystack's logical end, which is within the haystack, the span starts at or after the haystack start, and the size fits the address range), then the input the search actually runs on (`toEnd`) is well formed on its own haystack, with no end cut below its size. -/
theorem Valid.toEnd {i : Input} (h : i.Valid) : i.toEnd.ValidH := sorry
end Input
end RegexAutomata
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexAutomata/Nfa/Thompson/Nfa.lean:100-100"
section
namespace Leangrep
namespace RegexAutomata
namespace Input
/-- Preparing a regex search input with `toEnd` (cutting the haystack at its logical end) keeps its "stop at the earliest match" setting. -/
theorem toEnd_earliest (i : Input) : i.toEnd.earliest = i.earliest := sorry
end Input
end RegexAutomata
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexAutomata/Nfa/Thompson/Nfa.lean:101-101"
section
namespace Leangrep
namespace RegexAutomata
namespace Input
/-- Preparing a regex search input with `toEnd` (cutting the haystack at its logical end) keeps its haystack start position. -/
theorem toEnd_haystackStart (i : Input) : i.toEnd.haystackStart = i.haystackStart := sorry
end Input
end RegexAutomata
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexAutomata/Nfa/Thompson/Nfa.lean:99-99"
section
namespace Leangrep
namespace RegexAutomata
namespace Input
/-- Preparing a regex search input with `toEnd` (cutting the haystack at its logical end) keeps the span being searched. -/
theorem toEnd_span (i : Input) : i.toEnd.span = i.span := sorry
end Input
end RegexAutomata
end Leangrep
end
