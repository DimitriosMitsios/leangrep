import Challenge.Definitions.CODE_Leangrep_Globset

-- statement from "PROOF/LeangrepProofs/Globset.lean:71-78"
section
namespace Leangrep
namespace Globset
-- (open dropped: names nothing in the Challenge)
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem addTo_getD (m : Std.HashMap ByteArray (Array Nat)) (key : String) (i : Nat) (k : ByteArray) :
    (GlobSet.addTo m key i).getD k #[] = if key.toUTF8 = k then (m.getD k #[]).push i else m.getD k #[] := sorry
end Globset
end Leangrep
end
