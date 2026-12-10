import Challenge.Definitions.CODE_Leangrep_RegexSyntax_Utf8

-- statement from "PROOF/LeangrepProofs/RegexSyntax/Utf8.lean:833-838"
section
namespace Leangrep
namespace RegexSyntax
namespace Utf8
-- (open dropped: names nothing in the Challenge)
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem maxSV_val (i : Nat) (hi : i ∈ List.range' 1 (MAX_UTF8_BYTES - 1)) :
    (maxScalarValue i).toNat = 127 ∨ (maxScalarValue i).toNat = 2047 ∨
      (maxScalarValue i).toNat = 65535 := sorry
end Utf8
end RegexSyntax
end Leangrep
end
