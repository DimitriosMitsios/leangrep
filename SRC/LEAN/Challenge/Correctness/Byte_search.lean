import Challenge.Definitions.SPEC_LeangrepSpec_SPECS_FOR_HUMANS_Correctness_ByteSearch

-- statement from "PROOF/LeangrepProofs/Specs/ByteSearch.lean:28-29"
section
namespace LeangrepProofs
/-- leangrep's backward search for either of two bytes finds exactly the last position in the search range that holds one of them, on text whose size fits the computer's address range. -/
theorem memrchr2_finds_last : LeangrepSpec.memrchr2_finds_last := sorry
end LeangrepProofs
end

-- statement from "PROOF/LeangrepProofs/Specs/ByteSearch.lean:31-32"
section
namespace LeangrepProofs
/-- leangrep's backward search for any of three bytes finds exactly the last position in the search range that holds one of them, on text whose size fits the computer's address range. -/
theorem memrchr3_finds_last : LeangrepSpec.memrchr3_finds_last := sorry
end LeangrepProofs
end
