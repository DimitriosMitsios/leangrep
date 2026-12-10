import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Packed_Teddy_Builder

-- copied from "CODE/Leangrep/AhoCorasick/Packed/RabinKarp.lean:40-45"
section
namespace Leangrep
namespace AhoCorasick
namespace Packed
/-- A needle found: its ID (its index in the needles) and its span. -/
structure Match where
  id : Nat
  start : Nat
  stop : Nat
  deriving Repr, BEq, Inhabited
end Packed
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Packed/RabinKarp.lean:47-52"
section
namespace Leangrep
namespace AhoCorasick
namespace Packed
structure RabinKarp where
  patterns : Array ByteArray
  buckets : Array (Array (UInt64 × Nat))
  hashLen : Nat
  hash2pow : UInt64
  deriving Inhabited
end Packed
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Packed/RabinKarp.lean:162-175"
section
namespace Leangrep
namespace AhoCorasick
namespace Packed
namespace RabinKarp
/-- A skip table for a needle set: one byte offset `k` below the hash length, and the needles
filed by their byte at `k`. A position whose byte at `k` is not in `set` starts no needle. -/
structure Skip where
  /-- The offset whose byte is tested, below `hashLen`. -/
  k : Nat
  /-- `set[b] ≠ 0` iff some needle has byte `b` at offset `k`. -/
  set : ByteArray
  hs : set.size = 256
  /-- `groups[b]`: the needles with byte `b` at offset `k`, in ID order. -/
  groups : Array (Array Nat)
  /-- Verify a candidate by its window hash (short windows) and not needle by needle. -/
  byHash : Bool
  /-- The Teddy searcher of the same needles (P21.16): what the C of `Teddy.find` reads. -/
  teddy : Teddy
end RabinKarp
end Packed
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Packed/RabinKarp.lean:180-182"
section
namespace Leangrep
namespace AhoCorasick
namespace Packed
namespace RabinKarp
def offsetGroups (patterns : Array ByteArray) (k : Nat) : Array (Array Nat) :=
  (List.range patterns.size).foldl (fun g id => g.modify (patterns[id]![k]!).toNat (·.push id))
    (.replicate 256 #[])
end RabinKarp
end Packed
end AhoCorasick
end Leangrep
end
