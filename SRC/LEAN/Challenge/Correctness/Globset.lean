import Challenge.Definitions.CODE_Leangrep_Globset

-- statement from "PROOF/LeangrepProofs/Globset.lean:71-78"
section
namespace Leangrep
namespace Globset
-- (open dropped: names nothing in the Challenge)
/-- Adding glob index i under a key to the glob set's lookup table appends i to the list stored under that key's UTF-8 bytes (an empty list if none) and leaves every other key's list unchanged. -/
theorem addTo_getD (m : Std.HashMap ByteArray (Array Nat)) (key : String) (i : Nat) (k : ByteArray) :
    (GlobSet.addTo m key i).getD k #[] = if key.toUTF8 = k then (m.getD k #[]).push i else m.getD k #[] := sorry
end Globset
end Leangrep
end
