import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Nfa_Thompson_LiteralTrie

-- copied from "PROOF/LeangrepProofs/RegexAutomata/Nfa/Thompson/LiteralTrie.lean:71-75"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
namespace LiteralTrie
/-- The trie after `getOrAddState` pushed a leaf and inserted the transition `x` at `i` of `p`. -/
def insertChild (self : LiteralTrie) (p i : Nat) (x : Transition) : LiteralTrie :=
  { states := (self.states.push {}).modify p fun s =>
      { s with transitions := s.transitions.insertIdx! i x }
    rev := self.rev }
end LiteralTrie
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end
