import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Search

-- copied from "SPEC/LeangrepSpec/Defs/RegexAutomata/Nfa/Thompson/Nfa.lean:130-136"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
-- (open dropped: names nothing in the Challenge)
-- (open dropped: names nothing in the Challenge)
/-- What a search needs of its input: the span ends at or before the haystack's end, which is at
or before the haystack's size (A-80). -/
structure _root_.Leangrep.RegexAutomata.Input.Valid (input : Input) : Prop where
  end_le : input.end ≤ input.haystackEnd
  hend_le : input.haystackEnd ≤ input.haystack.size
  hs_le : input.haystackStart ≤ input.start
  size_lt : input.haystack.size < USize.size
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end
