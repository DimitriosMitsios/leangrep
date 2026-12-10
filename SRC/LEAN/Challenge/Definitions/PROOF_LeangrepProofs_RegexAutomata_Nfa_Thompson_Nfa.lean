import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Search

-- copied from "PROOF/LeangrepProofs/RegexAutomata/Nfa/Thompson/Nfa.lean:77-84"
section
namespace Leangrep
namespace RegexAutomata
namespace Input
/-- What a search needs of its input, on the haystack itself: `Input.Valid` as it read before P21.19, and no
end but the haystack's size (so a search entry runs on the input itself, `toEnd_self`, and `logical` is the
haystack, `logical_eq`). -/
structure ValidH (input : Input) : Prop where
  end_le : input.end ≤ input.haystack.size
  hs_le : input.haystackStart ≤ input.start
  size_lt : input.haystack.size < USize.size
  noEnd : input.haystackEnd = input.haystack.size
end Input
end RegexAutomata
end Leangrep
end
