-- copied from "CODE/Leangrep/AhoCorasick/Packed/Teddy/Builder.lean:45-46"
section
namespace Leangrep
namespace AhoCorasick
namespace Packed
namespace Teddy
/-- The blob's size. -/
def blobSize : Nat := 704
end Teddy
end Packed
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Packed/Teddy/Builder.lean:48-64"
section
namespace Leangrep
namespace AhoCorasick
namespace Packed
namespace Teddy
/-- `Teddy::new`'s bucket of each needle, for `nb` buckets (8 slim, 16 fat): needles whose first
`maskLen` bytes have the same low nybbles share a bucket (so every needle that matches at one position
is in one bucket); a new key gets bucket `nb - 1 - id % nb`. -/
def buckets (pats : Array ByteArray) (maskLen nb : Nat) : Array Nat := Id.run do
  -- the low nybbles of the first `maskLen` bytes, as one number (Rust: `Pattern::low_nybbles`)
  let key (p : ByteArray) : Nat := (List.range maskLen).foldl (fun k i => 16 * k + (p[i]! &&& 0xF).toNat) 0
  let mut seen : List (Nat × Nat) := []
  let mut out : Array Nat := #[]
  for id in [0:pats.size] do
    let k := key pats[id]!
    match seen.lookup k with
    | some b => out := out.push b
    | none =>
      let b := nb - 1 - id % nb
      out := out.push b
      seen := (k, b) :: seen
  return out
end Teddy
end Packed
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Packed/Teddy/Builder.lean:66-76"
section
namespace Leangrep
namespace AhoCorasick
namespace Packed
namespace Teddy
/-- Write the bucket lists of `bucketOf` (`nb` buckets) at `starts` (`nb + 1` bytes) and `ids`. -/
def putBuckets (blob : ByteArray) (bucketOf : Array Nat) (nb starts ids : Nat) : ByteArray := Id.run do
  let mut blob := blob
  let mut q := 0
  for b in [0:nb] do
    blob := blob.set! (starts + b) q.toUInt8
    for id in [0:bucketOf.size] do
      if bucketOf[id]! == b then
        blob := blob.set! (ids + q) id.toUInt8
        q := q + 1
  blob.set! (starts + nb) q.toUInt8
end Teddy
end Packed
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Packed/Teddy/Builder.lean:78-80"
section
namespace Leangrep
namespace AhoCorasick
namespace Packed
namespace Teddy
/-- `blob[i] |= bit`. -/
@[inline] def orAt (blob : ByteArray) (i : Nat) (bit : UInt8) : ByteArray :=
  blob.set! i (blob[i]! ||| bit)
end Teddy
end Packed
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Packed/Teddy/Builder.lean:82-114"
section
namespace Leangrep
namespace AhoCorasick
namespace Packed
namespace Teddy
/-- The blob for the needles `pats` (the table in the module header), or empty when Teddy does not
apply: no needle, an empty needle, or more than 64. -/
def build (pats : Array ByteArray) : ByteArray := Id.run do
  if pats.size == 0 || pats.size > 64 || pats.any (·.isEmpty) then return .empty
  let minLen := pats.foldl (fun m p => min m p.size) pats[0]!.size
  let maskLen := min 4 minLen
  let slim := buckets pats maskLen 8
  let fat := buckets pats maskLen 16
  let mut blob := ByteArray.mk (.replicate blobSize 0)
  blob := blob.set! 0 maskLen.toUInt8
  blob := blob.set! 1 pats.size.toUInt8
  for i in [0:8] do
    blob := blob.set! (8 + i) (minLen >>> (8 * i)).toUInt8
  blob := putBuckets blob slim 8 16 64
  blob := putBuckets blob fat 16 32 128
  for id in [0:pats.size] do
    for i in [0:maskLen] do
      let byte := pats[id]![i]!
      let lo := (byte &&& 0xF).toNat
      let hi := (byte >>> 4).toNat
      -- `SlimMaskBuilder::add`: the bucket's bit, in both 16-byte halves
      let bit : UInt8 := 1 <<< slim[id]!.toUInt8
      blob := orAt blob (192 + 32 * i + lo) bit
      blob := orAt blob (192 + 32 * i + lo + 16) bit
      blob := orAt blob (320 + 32 * i + hi) bit
      blob := orAt blob (320 + 32 * i + hi + 16) bit
      -- `FatMaskBuilder::add`: buckets 0 to 7 in the low half, 8 to 15 in the high half
      let b := fat[id]!
      let off := if b < 8 then 0 else 16
      let fbit : UInt8 := 1 <<< (b % 8).toUInt8
      blob := orAt blob (448 + 32 * i + lo + off) fbit
      blob := orAt blob (576 + 32 * i + hi + off) fbit
  return blob
end Teddy
end Packed
end AhoCorasick
end Leangrep
end

-- copied from "CODE/Leangrep/AhoCorasick/Packed/Teddy/Builder.lean:118-123"
section
namespace Leangrep
namespace AhoCorasick
namespace Packed
/-- A Teddy searcher: the needles, in ID order, and their blob. `h` ties the blob to the needles, so
the C of `Teddy.find` only ever reads a blob that `build` made from the needles it is given. -/
structure Teddy where
  patterns : Array ByteArray
  blob : ByteArray
  h : blob = Teddy.build patterns
end Packed
end AhoCorasick
end Leangrep
end
