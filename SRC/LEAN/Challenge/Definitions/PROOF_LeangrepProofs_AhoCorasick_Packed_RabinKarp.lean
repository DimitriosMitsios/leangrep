-- copied from "PROOF/LeangrepProofs/AhoCorasick/Packed/RabinKarp.lean:1054-1056"
section
namespace Leangrep
namespace AhoCorasick
namespace Packed
-- (open dropped: names nothing in the Challenge)
/-- The fold of `offsetGroups`, as a function of the number of needles filed. -/
def groupsOf (patterns : Array ByteArray) (k n : Nat) : Array (Array Nat) :=
  (List.range n).foldl (fun g id => g.modify (patterns[id]![k]!).toNat (·.push id)) (.replicate 256 #[])
end Packed
end AhoCorasick
end Leangrep
end
