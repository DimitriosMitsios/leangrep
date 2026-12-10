-- copied from "SPEC/LeangrepSpec/Defs/Searcher/Lines.lean:11-14"
section
namespace Leangrep
namespace Searcher
-- (open dropped: names nothing in the Challenge)
/-- `[s, e)` is a line of `bytes[.. stop]` for the terminator `t`: not empty, no terminator before
its last byte, and it ends with a terminator or at `stop`. -/
def IsLine (t : UInt8) (bytes : ByteArray) (stop s e : Nat) : Prop :=
  s < e ∧ e ≤ stop ∧ (∀ j, s ≤ j → j + 1 < e → bytes[j]! ≠ t) ∧ (bytes[e - 1]! = t ∨ e = stop)
end Searcher
end Leangrep
end
