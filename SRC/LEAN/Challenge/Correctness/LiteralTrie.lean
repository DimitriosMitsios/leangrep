import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Nfa_Thompson_LiteralTrie
import Challenge.Definitions.PROOF_LeangrepProofs_RegexAutomata_Nfa_Thompson_LiteralTrie

-- statement from "PROOF/LeangrepProofs/RegexAutomata/Nfa/Thompson/LiteralTrie.lean:295-295"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
namespace LiteralTrie
section
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem ic_rev (t : LiteralTrie) (p i : Nat) (x : Transition) : (t.insertChild p i x).rev = t.rev := sorry
end
end LiteralTrie
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end
