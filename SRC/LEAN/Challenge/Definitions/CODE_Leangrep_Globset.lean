import Std.Data.HashMap

-- copied from "CODE/Leangrep/Globset.lean:175-177"
section
namespace Leangrep
namespace Globset
-- (open dropped: names nothing in the Challenge)
namespace GlobSet
def addTo (m : Std.HashMap ByteArray (Array Nat)) (key : String) (i : Nat) :
    Std.HashMap ByteArray (Array Nat) :=
  m.alter key.toUTF8 fun v => some ((v.getD #[]).push i)
end GlobSet
end Globset
end Leangrep
end
