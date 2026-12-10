import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Primitives

-- copied from "CODE/Leangrep/RegexAutomata/Util/Wire.lean:39-52"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Wire
open Leangrep.RegexAutomata (PatternID PatternIDError StateID StateIDError)
/-- `DeserializeErrorKind`: why reading an object from bytes failed. -/
inductive DeserializeError where
  | generic (msg : String)
  | bufferTooSmall (what : String)
  | invalidUsize (what : String)
  | versionMismatch (expected found : UInt32)
  | endianMismatch (expected found : UInt32)
  /-- Never made: alignment is not ported. Kept so every kind has its text. -/
  | alignmentMismatch (alignment address : Nat)
  | labelMismatch (expected : String)
  | arithmeticOverflow (what : String)
  | patternID (err : PatternIDError) (what : String)
  | stateID (err : StateIDError) (what : String)
  deriving Repr, Inhabited
end Wire
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Wire.lean:79-82"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Wire
open Leangrep.RegexAutomata (PatternID PatternIDError StateID StateIDError)
/-- `check_slice_len`: `slice[off..]` holds at least `atLeastLen` bytes. -/
def checkSliceLen (slice : ByteArray) (off atLeastLen : Nat) (what : String) :
    Except DeserializeError PUnit :=
  if slice.size - off < atLeastLen then .error (.bufferTooSmall what) else pure ⟨⟩
end Wire
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Wire.lean:84-89"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Wire
open Leangrep.RegexAutomata (PatternID PatternIDError StateID StateIDError)
/-- `read_u128`: the little-endian `u128` at `off`. The caller checked the length. -/
def readU128 (slice : ByteArray) (off : Nat) : Nat := Id.run do
  let mut n := 0
  for i in [0:16] do
    n := n ||| (slice[off + i]!.toNat <<< (8 * i))
  return n
end Wire
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Wire.lean:91-95"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Wire
open Leangrep.RegexAutomata (PatternID PatternIDError StateID StateIDError)
/-- `try_read_u128`. -/
def tryReadU128 (slice : ByteArray) (off : Nat) (what : String) :
    Except DeserializeError (Nat × Nat) := do
  checkSliceLen slice off 16 what
  return (readU128 slice off, 16)
end Wire
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Wire.lean:108-111"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Wire
open Leangrep.RegexAutomata (PatternID PatternIDError StateID StateIDError)
/-- `read_u32`: the little-endian `u32` at `off`. The caller checked the length. -/
def readU32 (slice : ByteArray) (off : Nat) : UInt32 :=
  slice[off]!.toUInt32 ||| (slice[off + 1]!.toUInt32 <<< 8) |||
    (slice[off + 2]!.toUInt32 <<< 16) ||| (slice[off + 3]!.toUInt32 <<< 24)
end Wire
end Util
end RegexAutomata
end Leangrep
end
