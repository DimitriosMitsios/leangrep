import Challenge.Definitions.SPEC_LeangrepSpec_SECONDARY_SPECS_LiteralShortcuts

-- statement from "PROOF/LeangrepProofs/Specs/LiteralShortcuts.lean:38-39"
section
namespace LeangrepProofs
/-- When leangrep decides to search a pattern as a plain list of fixed texts, the pattern is a single alternation of 3,000 or more alternatives, the list has one text per alternative, in order, and each alternative is a literal (or a concatenation of literals) whose bytes are exactly that text. -/
theorem literal_alternation_extracted : LeangrepSpec.literal_alternation_extracted := sorry
end LeangrepProofs
end
