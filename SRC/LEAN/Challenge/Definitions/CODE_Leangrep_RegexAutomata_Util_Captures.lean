import Std.Data.HashMap
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Primitives

-- copied from "CODE/Leangrep/RegexAutomata/Util/Captures.lean:82-94"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Captures
/-- The capture groups of every pattern of a regex: their names, and the slots a search
writes their offsets to.

Slots: the implicit group 0 of pattern `pid` has slots `2 * pid` and `2 * pid + 1`. The
explicit groups (index > 0) follow all implicit ones, pattern by pattern, two slots per group
in index order. With one pattern, group `i` has slots `2 * i` and `2 * i + 1`. -/
structure GroupInfo where
  /-- For each pattern, the slots of its explicit groups, `[start, end)`. -/
  slotRanges : Array (SmallIndex × SmallIndex) := #[]
  /-- For each pattern, a map from its group names to their indices. -/
  nameToIndex : Array (Std.HashMap String SmallIndex) := #[]
  /-- For each pattern, the name of each group, by index. -/
  indexToName : Array (Array (Option String)) := #[]
end Captures
end Util
end RegexAutomata
end Leangrep
end
