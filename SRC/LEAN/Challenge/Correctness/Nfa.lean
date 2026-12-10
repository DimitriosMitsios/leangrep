import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Search
import Challenge.Definitions.PROOF_LeangrepProofs_RegexAutomata_Nfa_Thompson_Nfa
import Challenge.Definitions.SPEC_LeangrepSpec_Defs_RegexAutomata_Nfa_Thompson_Nfa

-- statement from "PROOF/LeangrepProofs/RegexAutomata/Nfa/Thompson/Nfa.lean:103-104"
section
namespace Leangrep
namespace RegexAutomata
namespace Input
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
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
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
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
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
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
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem toEnd_span (i : Input) : i.toEnd.span = i.span := sorry
end Input
end RegexAutomata
end Leangrep
end
