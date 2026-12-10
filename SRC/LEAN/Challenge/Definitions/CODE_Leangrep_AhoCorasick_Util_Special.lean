-- copied from "CODE/Leangrep/AhoCorasick/Util/Special.lean:13-20"
section
namespace Leangrep
namespace AhoCorasick
namespace Util
/-- `Special`: every state at or below `maxSpecialId` is dead, a match state or (with a
prefilter, which the port does not have) a start state. -/
structure Special where
  maxSpecialId : Nat := 0
  maxMatchId : Nat := 0
  startUnanchoredId : Nat := 0
  startAnchoredId : Nat := 0
  deriving Inhabited, Repr, BEq
end Util
end AhoCorasick
end Leangrep
end
