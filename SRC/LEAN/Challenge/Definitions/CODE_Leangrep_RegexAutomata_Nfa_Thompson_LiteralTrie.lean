import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Primitives

-- copied from "CODE/Leangrep/RegexAutomata/Nfa/Thompson/LiteralTrie.lean:21-25"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
/-- A compiled sub-expression: the NFA sub-graph from `start` to `end` (Rust: `compiler.rs`). -/
structure ThompsonRef where
  start : StateID
  «end» : StateID
  deriving BEq, Repr, Inhabited
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Nfa/Thompson/LiteralTrie.lean:29-33"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
namespace LiteralTrie
/-- A transition in the trie, on `byte` to the state `next`. -/
structure Transition where
  byte : UInt8
  next : StateID
  deriving Inhabited
end LiteralTrie
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Nfa/Thompson/LiteralTrie.lean:35-41"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
namespace LiteralTrie
/-- A trie state. `chunks` are the frozen chunks, as index ranges into `transitions`; the
transitions after the last one form the active chunk. Marking the state as a match freezes
the active chunk. A leaf (no transitions) is always a match state. -/
structure State where
  transitions : Array Transition := #[]
  chunks : Array (Nat × Nat) := #[]
  deriving Inhabited
end LiteralTrie
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Nfa/Thompson/LiteralTrie.lean:86-91"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
/-- A trie of literals that keeps leftmost-first semantics. -/
structure LiteralTrie where
  states : Array LiteralTrie.State := #[{}]
  /-- Add literals back to front (for a reverse NFA). -/
  rev : Bool := false
  deriving Inhabited
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end
