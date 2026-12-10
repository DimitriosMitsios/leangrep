import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Primitives

-- copied from "CODE/Leangrep/RegexAutomata/Util/SparseSet.lean:17-23"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
/-- A sparse set of state IDs: `dense[0:len]` are the members, in insertion order, and
`sparse[id]` is the index of `id` in `dense` if `id` is a member. -/
structure SparseSet where
  len : Nat
  dense : Array StateID
  sparse : Array StateID
  deriving Inhabited
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/SparseSet.lean:27-27"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace SparseSet
def clear (self : SparseSet) : SparseSet := { self with len := 0 }
end SparseSet
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/SparseSet.lean:40-40"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace SparseSet
def isEmpty (self : SparseSet) : Bool := self.len == 0
end SparseSet
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/SparseSet.lean:62-63"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace SparseSet
/-- The members in insertion order. -/
def iter (self : SparseSet) : Array StateID := self.dense.extract 0 self.len
end SparseSet
end Util
end RegexAutomata
end Leangrep
end
