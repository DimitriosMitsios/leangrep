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
/-- Inserting a child transition into the literal trie (`insertChild`) does not change whether the trie adds literals back to front (its `rev` flag). -/
theorem ic_rev (t : LiteralTrie) (p i : Nat) (x : Transition) : (t.insertChild p i x).rev = t.rev := sorry
end
end LiteralTrie
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end
