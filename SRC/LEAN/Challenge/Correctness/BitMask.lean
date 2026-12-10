-- statement from "PROOF/LeangrepProofs/BitMask.lean:69-87"
section
namespace Leangrep
namespace Proofs
namespace BitMask
/-- For 32-bit numbers x at most y whose values differ outside the low six bits, setting all six low bits of x still gives a number strictly below y. -/
theorem or_mask_lt (x y : UInt32) (h : (x &&& ~~~0x3F) ≠ (y &&& ~~~0x3F)) (hxy : x ≤ y) :
    (x ||| 0x3F) < y := sorry
end BitMask
end Proofs
end Leangrep
end
