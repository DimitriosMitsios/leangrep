import Challenge.Definitions.CODE_Leangrep_Memchr
import Challenge.Definitions.SPEC_LeangrepSpec_Defs_Memchr

-- statement from "PROOF/LeangrepProofs/Memchr.lean:289-295"
section
namespace Leangrep
namespace Memchr
-- (open dropped: names nothing in the Challenge)
/-- For a haystack whose size fits in a machine word, `memchr2 b1 b2` returns position `i` exactly when `i` is the first position from `start` up to `min stop hay.size` (excluded) holding `b1` or `b2`; so it returns nothing when no such position exists. -/
theorem memchr2_eq_some_iff (b1 b2 : UInt8) (hay : ByteArray) (start stop i : Nat)
    (hsz : hay.size < USize.size) :
    memchr2 b1 b2 hay start stop = some i ↔
      IsFirst (fun x => x == b1 || x == b2) hay start (min stop hay.size) i := sorry
end Memchr
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/Memchr.lean:301-308"
section
namespace Leangrep
namespace Memchr
-- (open dropped: names nothing in the Challenge)
/-- For a haystack whose size fits in a machine word, `memchr3 b1 b2 b3` returns position `i` exactly when `i` is the first position from `start` up to `min stop hay.size` (excluded) holding one of the three bytes; so it returns nothing when no such position exists. -/
theorem memchr3_eq_some_iff (b1 b2 b3 : UInt8) (hay : ByteArray) (start stop i : Nat)
    (hsz : hay.size < USize.size) :
    memchr3 b1 b2 b3 hay start stop = some i ↔
      IsFirst (fun x => x == b1 || x == b2 || x == b3) hay start (min stop hay.size) i := sorry
end Memchr
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/Memchr.lean:266-272"
section
namespace Leangrep
namespace Memchr
-- (open dropped: names nothing in the Challenge)
/-- For a haystack whose size fits in a machine word, `memchr b` returns position `i` exactly when `i` is the first position from `start` up to `min stop hay.size` (excluded) holding byte `b`; so it returns nothing when no such position exists. -/
theorem memchr_eq_some_iff (b : UInt8) (hay : ByteArray) (start stop i : Nat)
    (hsz : hay.size < USize.size) :
    memchr b hay start stop = some i ↔ IsFirst (· == b) hay start (min stop hay.size) i := sorry
end Memchr
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/Memchr.lean:366-419"
section
namespace Leangrep
namespace Memchr
namespace memmem
/-- If the needle occurs at position `p` inside `hay[pos, stop)` (with `stop` within the haystack, whose size fits in a machine word) and the prefilter's two indices and bytes are taken from the needle, the packed-pair prefilter returns a candidate `c` with `pos ≤ c ≤ p`: it never skips past an occurrence. -/
theorem Prefilter.find_le_of_occurs (pf : Prefilter) (needle hay : ByteArray) (pos stop p : Nat)
    (hpf : pf.index1 < needle.size ∧ pf.index2 < needle.size ∧
      pf.byte1 = needle[pf.index1]! ∧ pf.byte2 = needle[pf.index2]!)
    (hsz : hay.size < USize.size) (hstop : stop ≤ hay.size)
    (hocc : pos ≤ p ∧ p + needle.size ≤ stop ∧ ∀ j, j < needle.size → hay[p + j]! = needle[j]!) :
    ∃ c, pf.find hay pos stop = some c ∧ pos ≤ c ∧ c ≤ p := sorry
end memmem
end Memchr
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/Memchr.lean:337-343"
section
namespace Leangrep
namespace Memchr
-- (open dropped: names nothing in the Challenge)
/-- For a haystack whose size fits in a machine word, `memrchr2 b1 b2` returns position `i` exactly when `i` is the last position from `start` up to `min stop hay.size` (excluded) holding `b1` or `b2`; so it returns nothing when no such position exists. -/
theorem memrchr2_eq_some_iff (b1 b2 : UInt8) (hay : ByteArray) (start stop i : Nat)
    (hsz : hay.size < USize.size) :
    memrchr2 b1 b2 hay start stop = some i ↔
      IsLast (fun x => x == b1 || x == b2) hay start (min stop hay.size) i := sorry
end Memchr
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/Memchr.lean:349-356"
section
namespace Leangrep
namespace Memchr
-- (open dropped: names nothing in the Challenge)
/-- For a haystack whose size fits in a machine word, `memrchr3 b1 b2 b3` returns position `i` exactly when `i` is the last position from `start` up to `min stop hay.size` (excluded) holding one of the three bytes; so it returns nothing when no such position exists. -/
theorem memrchr3_eq_some_iff (b1 b2 b3 : UInt8) (hay : ByteArray) (start stop i : Nat)
    (hsz : hay.size < USize.size) :
    memrchr3 b1 b2 b3 hay start stop = some i ↔
      IsLast (fun x => x == b1 || x == b2 || x == b3) hay start (min stop hay.size) i := sorry
end Memchr
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/Memchr.lean:314-320"
section
namespace Leangrep
namespace Memchr
-- (open dropped: names nothing in the Challenge)
/-- For a haystack whose size fits in a machine word, `memrchr b` returns position `i` exactly when `i` is the last position from `start` up to `min stop hay.size` (excluded) holding byte `b`; so it returns nothing when no such position exists. -/
theorem memrchr_eq_some_iff (b : UInt8) (hay : ByteArray) (start stop i : Nat)
    (hsz : hay.size < USize.size) :
    memrchr b hay start stop = some i ↔ IsLast (· == b) hay start (min stop hay.size) i := sorry
end Memchr
end Leangrep
end
