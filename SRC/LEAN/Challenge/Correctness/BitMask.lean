-- statement from "PROOF/LeangrepProofs/BitMask.lean:69-87"
section
namespace Leangrep
namespace Proofs
namespace BitMask
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem or_mask_lt (x y : UInt32) (h : (x &&& ~~~0x3F) ≠ (y &&& ~~~0x3F)) (hxy : x ≤ y) :
    (x ||| 0x3F) < y := sorry
end BitMask
end Proofs
end Leangrep
end
