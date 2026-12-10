-- copied from "CODE/Leangrep/Memchr.lean:42-45"
section
namespace Leangrep
namespace Memchr
/-- Clamp `[start, stop)` to the haystack. -/
@[inline] protected def clamp (hay : ByteArray) (start stop : Nat) : Nat × Nat :=
  let stop := min stop hay.size
  (min start stop, stop)
end Memchr
end Leangrep
end

-- copied from "CODE/Leangrep/Memchr.lean:47-64"
section
namespace Leangrep
namespace Memchr
/-- The first `i` in `[i, stop)` with `p hay[i]`, or `stop`. A `USize` loop: the caller checks
`stop ≤ hay.size` once, and `uget` needs no further bounds check. -/
@[specialize] protected def findByteFrom (p : UInt8 → Bool) (hay : @& ByteArray)
    (i stop : USize) (h : stop.toNat ≤ hay.size) : USize :=
  if hi : i < stop then
    if p (hay.uget i (Nat.lt_of_lt_of_le ((USize.lt_iff_toNat_lt).mp hi) h)) then i
    else Memchr.findByteFrom p hay (i + 1) stop h
  else stop
termination_by stop.toNat - i.toNat
decreasing_by
  have hlt := USize.lt_iff_toNat_lt.mp hi
  have hs := stop.toNat_lt_size
  have : (i + 1).toNat = i.toNat + 1 := by
    rw [USize.toNat_add]
    have h1 : (1 : USize).toNat = 1 := by simp
    rw [h1]
    exact Nat.mod_eq_of_lt (by have := USize.size_eq_two_pow; omega)
  omega
end Memchr
end Leangrep
end

-- copied from "CODE/Leangrep/Memchr.lean:66-87"
section
namespace Leangrep
namespace Memchr
/-- The last `i` in `[start, stop)` with `p hay[i]`, or `stop` (the original one) if none. -/
@[specialize] protected def rfindByteFrom (p : UInt8 → Bool) (hay : @& ByteArray)
    (start stop none : USize) (h : stop.toNat ≤ hay.size) : USize :=
  if hi : start < stop then
    let i := stop - 1
    have hi' : i.toNat < hay.size := by
      have a := USize.lt_iff_toNat_lt.mp hi
      have h1 : (1 : USize) ≤ stop := USize.le_iff_toNat_le.mpr (by simp; omega)
      rw [USize.toNat_sub_of_le _ _ h1]
      simp
      omega
    if p (hay.uget i hi') then i
    else Memchr.rfindByteFrom p hay start i none (Nat.le_of_lt hi')
  else none
termination_by stop.toNat
decreasing_by
  have a := USize.lt_iff_toNat_lt.mp hi
  have h1 : (1 : USize) ≤ stop := USize.le_iff_toNat_le.mpr (by simp; omega)
  show (stop - 1).toNat < stop.toNat
  rw [USize.toNat_sub_of_le _ _ h1]
  simp
  omega
end Memchr
end Leangrep
end

-- copied from "CODE/Leangrep/Memchr.lean:89-96"
section
namespace Leangrep
namespace Memchr
@[inline] protected def findByte (p : UInt8 → Bool) (hay : ByteArray) (start stop : Nat) :
    Option Nat :=
  let (start, stop) := Memchr.clamp hay start stop
  let stopU := stop.toUSize
  if h : stopU.toNat ≤ hay.size then
    let i := Memchr.findByteFrom p hay start.toUSize stopU h
    if i < stopU then some i.toNat else none
  else none
end Memchr
end Leangrep
end

-- copied from "CODE/Leangrep/Memchr.lean:98-105"
section
namespace Leangrep
namespace Memchr
@[inline] protected def rfindByte (p : UInt8 → Bool) (hay : ByteArray) (start stop : Nat) :
    Option Nat :=
  let (start, stop) := Memchr.clamp hay start stop
  let stopU := stop.toUSize
  if h : stopU.toNat ≤ hay.size then
    let i := Memchr.rfindByteFrom p hay start.toUSize stopU stopU h
    if i < stopU then some i.toNat else none
  else none
end Memchr
end Leangrep
end

-- copied from "CODE/Leangrep/Memchr.lean:113-117"
section
namespace Leangrep
namespace Memchr
/-- The first occurrence of `n1` in `hay[start:stop]`. -/
def memchr (n1 : UInt8) (hay : @& ByteArray) (start : @& Nat := 0) (stop : @& Nat := hay.size) :
    Option Nat :=
  Memchr.findByte (· == n1) hay start stop
end Memchr
end Leangrep
end

-- copied from "CODE/Leangrep/Memchr.lean:119-123"
section
namespace Leangrep
namespace Memchr
/-- The last occurrence of `n1` in `hay[start:stop]`. -/
def memrchr (n1 : UInt8) (hay : @& ByteArray) (start : @& Nat := 0) (stop : @& Nat := hay.size) :
    Option Nat :=
  Memchr.rfindByte (· == n1) hay start stop
end Memchr
end Leangrep
end

-- copied from "CODE/Leangrep/Memchr.lean:125-128"
section
namespace Leangrep
namespace Memchr
/-- The first occurrence of `n1` or `n2` in `hay[start:stop]`. -/
def memchr2 (n1 n2 : UInt8) (hay : ByteArray) (start : Nat := 0) (stop : Nat := hay.size) :
    Option Nat :=
  Memchr.findByte (fun b => b == n1 || b == n2) hay start stop
end Memchr
end Leangrep
end

-- copied from "CODE/Leangrep/Memchr.lean:130-133"
section
namespace Leangrep
namespace Memchr
/-- The last occurrence of `n1` or `n2` in `hay[start:stop]`. -/
def memrchr2 (n1 n2 : UInt8) (hay : ByteArray) (start : Nat := 0) (stop : Nat := hay.size) :
    Option Nat :=
  Memchr.rfindByte (fun b => b == n1 || b == n2) hay start stop
end Memchr
end Leangrep
end

-- copied from "CODE/Leangrep/Memchr.lean:135-138"
section
namespace Leangrep
namespace Memchr
/-- The first occurrence of `n1`, `n2` or `n3` in `hay[start:stop]`. -/
def memchr3 (n1 n2 n3 : UInt8) (hay : ByteArray) (start : Nat := 0)
    (stop : Nat := hay.size) : Option Nat :=
  Memchr.findByte (fun b => b == n1 || b == n2 || b == n3) hay start stop
end Memchr
end Leangrep
end

-- copied from "CODE/Leangrep/Memchr.lean:140-143"
section
namespace Leangrep
namespace Memchr
/-- The last occurrence of `n1`, `n2` or `n3` in `hay[start:stop]`. -/
def memrchr3 (n1 n2 n3 : UInt8) (hay : ByteArray) (start : Nat := 0)
    (stop : Nat := hay.size) : Option Nat :=
  Memchr.rfindByte (fun b => b == n1 || b == n2 || b == n3) hay start stop
end Memchr
end Leangrep
end

-- copied from "CODE/Leangrep/Memchr.lean:176-179"
section
namespace Leangrep
namespace Memchr
namespace memmem
/-- `ApproximateByteSet`: bit `b % 64` set for each byte `b` of the needle. -/
structure ApproximateByteSet where
  bits : UInt64
  deriving Inhabited
end memmem
end Memchr
end Leangrep
end

-- copied from "CODE/Leangrep/Memchr.lean:258-262"
section
namespace Leangrep
namespace Memchr
namespace memmem
/-- How far Two-Way moves after a mismatch in the left half. -/
inductive Shift where
  | small (period : Nat)
  | large (shift : Nat)
  deriving Inhabited
end memmem
end Memchr
end Leangrep
end

-- copied from "CODE/Leangrep/Memchr.lean:291-296"
section
namespace Leangrep
namespace Memchr
namespace memmem
/-- `TwoWay`: the needle's critical position, the shift, and the byte set. -/
structure TwoWay where
  byteset : ApproximateByteSet
  criticalPos : Nat
  shift : Shift
  deriving Inhabited
end memmem
end Memchr
end Leangrep
end

-- copied from "CODE/Leangrep/Memchr.lean:328-334"
section
namespace Leangrep
namespace Memchr
namespace memmem
/-- `Prefilter` with the `fallback` kind: `packedpair::Finder`'s two bytes and offsets. -/
structure Prefilter where
  byte1 : UInt8
  byte2 : UInt8
  index1 : Nat
  index2 : Nat
  deriving Repr
end memmem
end Memchr
end Leangrep
end

-- copied from "CODE/Leangrep/Memchr.lean:343-359"
section
namespace Leangrep
namespace Memchr
namespace memmem
/-- `packedpair::Finder::find_prefilter` on `hay[pos:stop]`: the start of the first candidate
at or after `pos` whose two rare bytes are in place. -/
def Prefilter.find (self : Prefilter) (hay : ByteArray) (pos stop : Nat) : Option Nat :=
  let rec go (i : Nat) : Option Nat :=
    if i < stop then
      match memchr self.byte1 hay i stop with
      | none => none
      | some found =>
        let next := max (found + 1) (i + 1)
        if found < pos + self.index1 then go next else
        let aligned1 := found - self.index1
        let aligned2 := aligned1 + self.index2
        if aligned2 < stop && hay[aligned2]! == self.byte2 then some aligned1 else go next
    else none
  termination_by stop - i
  decreasing_by all_goals omega
  go pos
end memmem
end Memchr
end Leangrep
end

-- copied from "CODE/Leangrep/Memchr.lean:644-649"
section
namespace Leangrep
namespace Memchr
namespace memmem
/-- `SearcherKind` on the portable path. -/
inductive SearcherKind where
  | empty
  | oneByte (b : UInt8)
  | twoWay (tw : TwoWay) (pre : Option Prefilter)
  deriving Inhabited
end memmem
end Memchr
end Leangrep
end

-- copied from "CODE/Leangrep/Memchr.lean:651-655"
section
namespace Leangrep
namespace Memchr
namespace memmem
/-- A forward searcher for one needle, built once and used for many searches. -/
structure Finder where
  needle : ByteArray
  kind : SearcherKind
  deriving Inhabited
end memmem
end Memchr
end Leangrep
end
