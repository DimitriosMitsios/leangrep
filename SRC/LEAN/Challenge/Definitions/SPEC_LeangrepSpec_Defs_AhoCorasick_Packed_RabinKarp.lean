import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Packed_RabinKarp

-- copied from "SPEC/LeangrepSpec/Defs/AhoCorasick/Packed/RabinKarp.lean:10-12"
section
namespace Leangrep
namespace AhoCorasick
namespace Packed
open RabinKarp
/-- `pat` occurs in `hay` at `pos` and ends by `stop`. -/
def Occurs (pat hay : ByteArray) (pos stop : Nat) : Prop :=
  pos + pat.size ≤ stop ∧ ∀ j, j < pat.size → hay[pos + j]! = pat[j]!
end Packed
end AhoCorasick
end Leangrep
end

-- copied from "SPEC/LeangrepSpec/Defs/AhoCorasick/Packed/RabinKarp.lean:18-27"
section
namespace Leangrep
namespace AhoCorasick
namespace Packed
open RabinKarp
/-- `m` is the leftmost-first match of `pats` in `hay[pos:stop]`: the smallest start, then the
smallest needle index, the needle ending by `stop`. -/
structure IsLeftmostFirst (pats : Array ByteArray) (hay : ByteArray) (pos stop : Nat) (m : Match) :
    Prop where
  id_lt : m.id < pats.size
  start_ge : pos ≤ m.start
  stop_eq : m.stop = m.start + pats[m.id]!.size
  occurs : Occurs pats[m.id]! hay m.start stop
  leftmost : ∀ p id, pos ≤ p → p < m.start → id < pats.size → ¬ Occurs pats[id]! hay p stop
  first : ∀ id, id < m.id → ¬ Occurs pats[id]! hay m.start stop
end Packed
end AhoCorasick
end Leangrep
end

-- copied from "SPEC/LeangrepSpec/Defs/AhoCorasick/Packed/RabinKarp.lean:33-35"
section
namespace Leangrep
namespace AhoCorasick
namespace Packed
open RabinKarp
/-- No needle occurs in `hay[pos:stop]`. -/
def NoOccurrence (pats : Array ByteArray) (hay : ByteArray) (pos stop : Nat) : Prop :=
  ∀ p id, pos ≤ p → id < pats.size → ¬ Occurs pats[id]! hay p stop
end Packed
end AhoCorasick
end Leangrep
end
