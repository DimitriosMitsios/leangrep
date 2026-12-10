-- copied from "CODE/Leangrep/RegexAutomata/Util/Primitives.lean:14-17"
section
namespace Leangrep
namespace RegexAutomata
/-- An index that fits in a `u32` and in an `i32`: at most `i32::MAX - 1`. -/
structure SmallIndex where
  val : UInt32
  deriving BEq, Ord, Hashable, Repr, Inhabited
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Primitives.lean:26-27"
section
namespace Leangrep
namespace RegexAutomata
namespace SmallIndex
/-- The largest index, `i32::MAX - 1`. -/
def MAX : SmallIndex := ⟨0x7FFF_FFFE⟩
end SmallIndex
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Primitives.lean:28-29"
section
namespace Leangrep
namespace RegexAutomata
namespace SmallIndex
/-- The number of representable indices. -/
def LIMIT : Nat := MAX.val.toNat + 1
end SmallIndex
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Primitives.lean:30-30"
section
namespace Leangrep
namespace RegexAutomata
namespace SmallIndex
def ZERO : SmallIndex := ⟨0⟩
end SmallIndex
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Primitives.lean:35-36"
section
namespace Leangrep
namespace RegexAutomata
namespace SmallIndex
/-- No range check; an out-of-range value wraps to 32 bits. -/
def newUnchecked (index : Nat) : SmallIndex := ⟨index.toUInt32⟩
end SmallIndex
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Primitives.lean:44-44"
section
namespace Leangrep
namespace RegexAutomata
namespace SmallIndex
def asUsize (self : SmallIndex) : Nat := self.val.toNat
end SmallIndex
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Primitives.lean:45-45"
section
namespace Leangrep
namespace RegexAutomata
namespace SmallIndex
def asU32 (self : SmallIndex) : UInt32 := self.val
end SmallIndex
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Primitives.lean:51-54"
section
namespace Leangrep
namespace RegexAutomata
/-- The identifier of a pattern: its position among the patterns of a regex. -/
structure PatternID where
  idx : SmallIndex
  deriving BEq, Ord, Hashable, Inhabited
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Primitives.lean:56-56"
section
namespace Leangrep
namespace RegexAutomata
instance : Repr PatternID := ⟨fun p _ => s!"PatternID({p.idx.val})"⟩
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Primitives.lean:58-61"
section
namespace Leangrep
namespace RegexAutomata
/-- A value too large for a `PatternID`. -/
structure PatternIDError where
  attempted : Nat
  deriving BEq, Repr, Inhabited
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Primitives.lean:67-67"
section
namespace Leangrep
namespace RegexAutomata
namespace PatternID
def ZERO : PatternID := ⟨SmallIndex.ZERO⟩
end PatternID
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Primitives.lean:74-74"
section
namespace Leangrep
namespace RegexAutomata
namespace PatternID
def newUnchecked (value : Nat) : PatternID := ⟨SmallIndex.newUnchecked value⟩
end PatternID
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Primitives.lean:91-94"
section
namespace Leangrep
namespace RegexAutomata
/-- The identifier of a state in a finite automaton. -/
structure StateID where
  idx : SmallIndex
  deriving BEq, Ord, Hashable, Inhabited
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Primitives.lean:96-96"
section
namespace Leangrep
namespace RegexAutomata
instance : Repr StateID := ⟨fun s _ => s!"StateID({s.idx.val})"⟩
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Primitives.lean:98-101"
section
namespace Leangrep
namespace RegexAutomata
/-- A value too large for a `StateID`. -/
structure StateIDError where
  attempted : Nat
  deriving BEq, Repr, Inhabited
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Primitives.lean:106-106"
section
namespace Leangrep
namespace RegexAutomata
namespace StateID
def LIMIT : Nat := SmallIndex.LIMIT
end StateID
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Primitives.lean:107-107"
section
namespace Leangrep
namespace RegexAutomata
namespace StateID
def ZERO : StateID := ⟨SmallIndex.ZERO⟩
end StateID
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Primitives.lean:114-114"
section
namespace Leangrep
namespace RegexAutomata
namespace StateID
def newUnchecked (value : Nat) : StateID := ⟨SmallIndex.newUnchecked value⟩
end StateID
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Primitives.lean:122-122"
section
namespace Leangrep
namespace RegexAutomata
namespace StateID
def asUsize (self : StateID) : Nat := self.idx.asUsize
end StateID
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Primitives.lean:123-123"
section
namespace Leangrep
namespace RegexAutomata
namespace StateID
def asU32 (self : StateID) : UInt32 := self.idx.asU32
end StateID
end RegexAutomata
end Leangrep
end
