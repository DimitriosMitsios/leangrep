-- copied from "SPEC/LeangrepSpec/Defs/Memchr.lean:9-11"
section
namespace Leangrep
namespace Memchr
/-- `i` is the first index of `[start, stop)` whose byte satisfies `p`. -/
def IsFirst (p : UInt8 → Bool) (hay : ByteArray) (start stop i : Nat) : Prop :=
  start ≤ i ∧ i < stop ∧ p hay[i]! = true ∧ ∀ j, start ≤ j → j < i → p hay[j]! = false
end Memchr
end Leangrep
end

-- copied from "SPEC/LeangrepSpec/Defs/Memchr.lean:16-18"
section
namespace Leangrep
namespace Memchr
/-- `i` is the last index of `[start, stop)` whose byte satisfies `p`. -/
def IsLast (p : UInt8 → Bool) (hay : ByteArray) (start stop i : Nat) : Prop :=
  start ≤ i ∧ i < stop ∧ p hay[i]! = true ∧ ∀ j, i < j → j < stop → p hay[j]! = false
end Memchr
end Leangrep
end
