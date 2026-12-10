-- copied from "CODE/Leangrep/Globset/Pathutil.lean:12-16"
section
namespace Leangrep
namespace Globset
namespace Pathutil
/-- The index of the last `b` among the first `i` bytes of `bs` (a total recursion, so that a
proof can unfold it: a `while` loop does not unfold; PLAN.md P13.45). -/
def rfindByteBefore (bs : ByteArray) (b : UInt8) : Nat → Option Nat
  | 0 => none
  | i + 1 => if bs[i]! == b then some i else rfindByteBefore bs b i
end Pathutil
end Globset
end Leangrep
end
