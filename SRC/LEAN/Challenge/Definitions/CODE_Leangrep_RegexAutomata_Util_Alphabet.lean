import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Wire

-- copied from "CODE/Leangrep/RegexAutomata/Util/Alphabet.lean:66-68"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Alphabet
open Wire
/-- `ByteClasses([u8; 256])`: the equivalence class of each byte. -/
structure ByteClasses where
  classes : ByteArray
end Alphabet
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Alphabet.lean:72-72"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Alphabet
open Wire
namespace ByteClasses
def empty : ByteClasses := ⟨ByteArray.mk (Array.replicate 256 0)⟩
end ByteClasses
end Alphabet
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Alphabet.lean:77-78"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Alphabet
open Wire
namespace ByteClasses
def set (self : ByteClasses) (byte cls : UInt8) : ByteClasses :=
  ⟨self.classes.set! byte.toNat cls⟩
end ByteClasses
end Alphabet
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Alphabet.lean:80-81"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Alphabet
open Wire
namespace ByteClasses
@[inline]
def get (self : ByteClasses) (byte : UInt8) : UInt8 := self.classes[byte.toNat]!
end ByteClasses
end Alphabet
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Alphabet.lean:83-83"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Alphabet
open Wire
namespace ByteClasses
def singletons : ByteClasses := ⟨ByteArray.mk (Array.ofFn fun (i : Fin 256) => i.val.toUInt8)⟩
end ByteClasses
end Alphabet
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Alphabet.lean:172-178"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Alphabet
open Wire
/-- A set of bytes in four machine words: bit `b % 64` of word `b / 64` is byte `b`. -/
structure ByteSet where
  w0 : UInt64 := 0
  w1 : UInt64 := 0
  w2 : UInt64 := 0
  w3 : UInt64 := 0
  deriving BEq, Repr, Inhabited
end Alphabet
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Alphabet.lean:184-187"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Alphabet
open Wire
namespace ByteSet
/-- The set as one number of 256 bits, bit `b` being byte `b`: the representation until P18.5b,
and the one the theorems about this type are stated in. `writeTo` reads it. -/
def toNat (self : ByteSet) : Nat :=
  self.w0.toNat ||| (self.w1.toNat <<< 64) ||| (self.w2.toNat <<< 128) ||| (self.w3.toNat <<< 192)
end ByteSet
end Alphabet
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Alphabet.lean:189-191"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Alphabet
open Wire
namespace ByteSet
/-- The set whose members are the bits of `n` below 256. `fromBytes` builds its result with it. -/
def ofNat (n : Nat) : ByteSet :=
  ⟨n.toUInt64, (n >>> 64).toUInt64, (n >>> 128).toUInt64, (n >>> 192).toUInt64⟩
end ByteSet
end Alphabet
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Alphabet.lean:193-198"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Alphabet
open Wire
namespace ByteSet
def add (self : ByteSet) (byte : UInt8) : ByteSet :=
  let m : UInt64 := 1 <<< (byte &&& 63).toUInt64
  if byte < 64 then { self with w0 := self.w0 ||| m }
  else if byte < 128 then { self with w1 := self.w1 ||| m }
  else if byte < 192 then { self with w2 := self.w2 ||| m }
  else { self with w3 := self.w3 ||| m }
end ByteSet
end Alphabet
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Alphabet.lean:200-203"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Alphabet
open Wire
namespace ByteSet
def contains (self : ByteSet) (byte : UInt8) : Bool :=
  let w := if byte < 64 then self.w0 else if byte < 128 then self.w1
    else if byte < 192 then self.w2 else self.w3
  (w >>> (byte &&& 63).toUInt64) &&& 1 != 0
end ByteSet
end Alphabet
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Alphabet.lean:205-210"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Alphabet
open Wire
namespace ByteSet
def remove (self : ByteSet) (byte : UInt8) : ByteSet :=
  let m : UInt64 := ~~~((1 : UInt64) <<< (byte &&& 63).toUInt64)
  if byte < 64 then { self with w0 := self.w0 &&& m }
  else if byte < 128 then { self with w1 := self.w1 &&& m }
  else if byte < 192 then { self with w2 := self.w2 &&& m }
  else { self with w3 := self.w3 &&& m }
end ByteSet
end Alphabet
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Alphabet.lean:237-242"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Alphabet
open Wire
namespace ByteSet
/-- `from_bytes`. Reads both buckets at `off`, as Rust does (D-024). -/
def fromBytes (slice : ByteArray) (off : Nat) : Except DeserializeError (ByteSet × Nat) := do
  checkSliceLen slice off 32 "byte set"
  let (low, nr1) ← tryReadU128 slice off "byte set low bucket"
  let (high, nr2) ← tryReadU128 slice off "byte set high bucket"
  return (ofNat (low ||| (high <<< 128)), nr1 + nr2)
end ByteSet
end Alphabet
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Alphabet.lean:256-260"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Alphabet
open Wire
/-- An approximation of the byte classes of an NFA: byte `b` is in the set when `b` and
`b + 1` may be in different classes. -/
structure ByteClassSet where
  set : ByteSet := {}
  deriving BEq, Repr, Inhabited
end Alphabet
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Alphabet.lean:264-264"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Alphabet
open Wire
namespace ByteClassSet
def empty : ByteClassSet := {}
end ByteClassSet
end Alphabet
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Alphabet.lean:266-269"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Alphabet
open Wire
namespace ByteClassSet
/-- The bytes `start..=end_` can be told apart from those outside. -/
def setRange (self : ByteClassSet) (start end_ : UInt8) : ByteClassSet :=
  let s := if start > 0 then self.set.add (start - 1) else self.set
  ⟨s.add end_⟩
end ByteClassSet
end Alphabet
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Alphabet.lean:274-280"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Alphabet
open Wire
namespace ByteClassSet
def byteClasses (self : ByteClassSet) : ByteClasses := Id.run do
  let mut classes := ByteClasses.empty
  let mut cls : UInt8 := 0
  for b in [0:256] do
    classes := classes.set b.toUInt8 cls
    if b < 255 && self.set.contains b.toUInt8 then cls := cls + 1
  return classes
end ByteClassSet
end Alphabet
end Util
end RegexAutomata
end Leangrep
end
