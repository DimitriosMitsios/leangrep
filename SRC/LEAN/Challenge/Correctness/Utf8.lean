import Challenge.Definitions.CODE_Leangrep_RegexSyntax_Utf8

-- statement from "PROOF/LeangrepProofs/RegexSyntax/Utf8.lean:833-838"
section
namespace Leangrep
namespace RegexSyntax
namespace Utf8
-- (open dropped: names nothing in the Challenge)
/-- For byte lengths 1, 2 and 3, the largest Unicode scalar value encodable in that many UTF-8 bytes, as used when splitting ranges into UTF-8 sequences, is 127, 2047 or 65535. -/
theorem maxSV_val (i : Nat) (hi : i ∈ List.range' 1 (MAX_UTF8_BYTES - 1)) :
    (maxScalarValue i).toNat = 127 ∨ (maxScalarValue i).toNat = 2047 ∨
      (maxScalarValue i).toNat = 65535 := sorry
end Utf8
end RegexSyntax
end Leangrep
end
