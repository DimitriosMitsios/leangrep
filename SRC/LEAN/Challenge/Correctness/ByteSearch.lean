import Challenge.Definitions.SPEC_LeangrepSpec_SECONDARY_SPECS_ByteSearch

-- statement from "PROOF/LeangrepProofs/Specs/ByteSearch.lean:34-35"
section
namespace LeangrepProofs
/-- leangrep's search for many fixed texts at once (Aho-Corasick, either kind of automaton), given at least one text and no empty text, returns a match exactly when it is the leftmost occurrence ending within the search range, and among occurrences at that position the one of the earliest text in the list. -/
theorem aho_corasick_finds_leftmost_first : LeangrepSpec.aho_corasick_finds_leftmost_first := sorry
end LeangrepProofs
end

-- statement from "PROOF/LeangrepProofs/Specs/ByteSearch.lean:37-38"
section
namespace LeangrepProofs
/-- leangrep's search for many fixed texts at once (Aho-Corasick, either kind of automaton), given at least one text and no empty text, reports nothing exactly when none of the texts occurs within the search range. -/
theorem aho_corasick_none_when_absent : LeangrepSpec.aho_corasick_none_when_absent := sorry
end LeangrepProofs
end

-- statement from "PROOF/LeangrepProofs/Specs/ByteSearch.lean:16-17"
section
namespace LeangrepProofs
/-- leangrep's search for either of two bytes returns a position exactly when it is the first position in the search range (clipped to the text) holding one of them, on text whose size fits the computer's address range. -/
theorem memchr2_finds_first : LeangrepSpec.memchr2_finds_first := sorry
end LeangrepProofs
end

-- statement from "PROOF/LeangrepProofs/Specs/ByteSearch.lean:19-20"
section
namespace LeangrepProofs
/-- leangrep's search for any of three bytes returns a position exactly when it is the first position in the search range (clipped to the text) holding one of them, on text whose size fits the computer's address range. -/
theorem memchr3_finds_first : LeangrepSpec.memchr3_finds_first := sorry
end LeangrepProofs
end

-- statement from "PROOF/LeangrepProofs/Specs/ByteSearch.lean:10-11"
section
namespace LeangrepProofs
/-- leangrep's search for a byte returns a position exactly when it is the first position in the search range (clipped to the text) holding that byte, on text whose size fits the computer's address range. -/
theorem memchr_finds_first : LeangrepSpec.memchr_finds_first := sorry
end LeangrepProofs
end

-- statement from "PROOF/LeangrepProofs/Specs/ByteSearch.lean:13-14"
section
namespace LeangrepProofs
/-- leangrep's search for a byte reports nothing exactly when the byte does not occur in the search range (clipped to the text), on text whose size fits the computer's address range. -/
theorem memchr_none_when_absent : LeangrepSpec.memchr_none_when_absent := sorry
end LeangrepProofs
end

-- statement from "PROOF/LeangrepProofs/Specs/ByteSearch.lean:22-23"
section
namespace LeangrepProofs
/-- leangrep's backward search for a byte returns a position exactly when it is the last position in the search range (clipped to the text) holding that byte, on text whose size fits the computer's address range. -/
theorem memrchr_finds_last : LeangrepSpec.memrchr_finds_last := sorry
end LeangrepProofs
end

-- statement from "PROOF/LeangrepProofs/Specs/ByteSearch.lean:25-26"
section
namespace LeangrepProofs
/-- leangrep's backward search for a byte reports nothing exactly when the byte does not occur in the search range (clipped to the text), on text whose size fits the computer's address range. -/
theorem memrchr_none_when_absent : LeangrepSpec.memrchr_none_when_absent := sorry
end LeangrepProofs
end
