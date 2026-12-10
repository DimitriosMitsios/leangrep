-- copied from "CODE/Leangrep/RegexSyntax/Hir/Interval.lean:28-34"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
/-- The bound of an interval (Rust's `Bound` trait): `UInt8` or `Char`. -/
class Bound (B : Type) where
  minValue : B
  maxValue : B
  asU32 : B → UInt32
  increment : B → B
  decrement : B → B
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir/Interval.lean:36-41"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
instance : Bound UInt8 where
  minValue := 0
  maxValue := 255
  asU32 b := b.toUInt32
  increment b := b + 1
  decrement b := b - 1
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir/Interval.lean:43-49"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
/-- `char` skips the surrogate gap `D800..=DFFF`. -/
instance : Bound Char where
  minValue := '\x00'
  maxValue := Char.ofNat 0x10FFFF
  asU32 c := c.val
  increment c := if c.val == 0xD7FF then Char.ofNat 0xE000 else Char.ofNat (c.val.toNat + 1)
  decrement c := if c.val == 0xE000 then Char.ofNat 0xD7FF else Char.ofNat (c.val.toNat - 1)
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir/Interval.lean:51-56"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
/-- A closed interval with bounds of type `B` (Rust's `Interval` trait). -/
class Interval (I : Type) (B : outParam Type) where
  lower : I → B
  upper : I → B
  /-- The interval with these bounds, in this order. -/
  raw : B → B → I
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir/Interval.lean:114-119"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
/-- A sorted set of non-overlapping, non-adjacent intervals. `folded` records that the set is
known to be case folded; it is only an optimisation, so equality ignores it, as in Rust. -/
structure IntervalSet (I : Type) where
  ranges : Array I
  folded : Bool
  deriving Repr, Inhabited
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir/Interval.lean:121-121"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
instance [BEq I] : BEq (IntervalSet I) := ⟨fun a b => a.ranges == b.ranges⟩
end Hir
end RegexSyntax
end Leangrep
end
