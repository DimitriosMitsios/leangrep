import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Look
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Primitives
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Wire
import Challenge.Definitions.CODE_Leangrep_RegexSyntax_Hir

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:36-43"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
/-- `write_varu32`: LEB128, seven bits a byte, low bits first. -/
def writeVaru32 (data : ByteArray) (n : UInt32) : ByteArray := Id.run do
  let mut data := data
  let mut n := n
  while n >= 0x80 do
    data := data.push (n.toUInt8 ||| 0x80)
    n := n >>> 7
  return data.push n.toUInt8
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:45-56"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
/-- `read_varu32`: the value at `off` and the count of bytes read; `(0, 0)` if the input ends
inside the varint. -/
def readVaru32 (data : ByteArray) (off : Nat) : UInt32 × Nat := Id.run do
  let mut n : UInt32 := 0
  let mut shift : UInt32 := 0
  for i in [off:data.size] do
    let b := data[i]!
    if b < 0x80 then
      return (n ||| (b.toUInt32 <<< shift), i + 1 - off)
    n := n ||| ((b.toUInt32 &&& 0x7F) <<< shift)
    shift := shift + 7
  return (0, 0)
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:58-61"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
/-- `write_vari32`: zig-zag encoding, then `write_varu32`. -/
def writeVari32 (data : ByteArray) (n : Int32) : ByteArray :=
  let un := n.toUInt32 <<< 1
  writeVaru32 data (if n < 0 then ~~~un else un)
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:63-67"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
/-- `read_vari32`. -/
def readVari32 (data : ByteArray) (off : Nat) : Int32 × Nat :=
  let (un, i) := readVaru32 data off
  let n := (un >>> 1).toInt32
  (if un &&& 1 != 0 then ~~~n else n, i)
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:69-72"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
/-- `write_u32`: append `n` as four little-endian bytes. -/
def writeU32 (dst : ByteArray) (n : UInt32) : ByteArray :=
  dst.push n.toUInt8 |>.push (n >>> 8).toUInt8 |>.push (n >>> 16).toUInt8
    |>.push (n >>> 24).toUInt8
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:78-78"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
namespace ReprSlice
def isMatch (r : ByteArray) : Bool := r[0]! &&& 1 != 0
end ReprSlice
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:79-79"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
namespace ReprSlice
def hasPatternIds (r : ByteArray) : Bool := r[0]! &&& 2 != 0
end ReprSlice
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:80-80"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
namespace ReprSlice
def isFromWord (r : ByteArray) : Bool := r[0]! &&& 4 != 0
end ReprSlice
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:81-81"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
namespace ReprSlice
def isHalfCrlf (r : ByteArray) : Bool := r[0]! &&& 8 != 0
end ReprSlice
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:82-82"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
namespace ReprSlice
def lookHave (r : ByteArray) : LookSet := LookSet.readRepr r 1
end ReprSlice
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:83-83"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
namespace ReprSlice
def lookNeed (r : ByteArray) : LookSet := LookSet.readRepr r 5
end ReprSlice
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:85-86"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
namespace ReprSlice
def encodedPatternLen (r : ByteArray) : Nat :=
  if !hasPatternIds r then 0 else (Wire.readU32 r 9).toNat
end ReprSlice
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:88-90"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
namespace ReprSlice
def patternOffsetEnd (r : ByteArray) : Nat :=
  let encoded := encodedPatternLen r
  if encoded == 0 then 9 else encoded * 4 + 13
end ReprSlice
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:99-107"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
namespace ReprSlice
def iterMatchPatternIds (r : ByteArray) : Array PatternID := Id.run do
  if !isMatch r then return #[]
  if !hasPatternIds r then return #[PatternID.ZERO]
  let mut pids := #[]
  let mut off := 13
  while off < patternOffsetEnd r do
    pids := pids.push (PatternID.newUnchecked (Wire.readU32 r off).toNat)
    off := off + 4
  return pids
end ReprSlice
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:109-110"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
namespace ReprSlice
def matchPatternIds (r : ByteArray) : Option (Array PatternID) :=
  if !isMatch r then none else some (iterMatchPatternIds r)
end ReprSlice
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:112-124"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
namespace ReprSlice
def iterNfaStateIds (r : ByteArray) : Array StateID := Id.run do
  let mut sids := #[]
  let mut off := patternOffsetEnd r
  let mut prev : Int32 := 0
  while off < r.size do
    let (delta, nr) := readVari32 r off
    -- a truncated varint (the builder never writes one): Rust loops forever, this stops
    if nr == 0 then break
    off := off + nr
    let sid := prev + delta
    prev := sid
    sids := sids.push (StateID.newUnchecked sid.toNatClampNeg)
  return sids
end ReprSlice
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:134-134"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
namespace ReprVec
def setIsFromWord (r : ByteArray) : ByteArray := r.set! 0 (r[0]! ||| 4)
end ReprVec
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:135-135"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
namespace ReprVec
def setIsHalfCrlf (r : ByteArray) : ByteArray := r.set! 0 (r[0]! ||| 8)
end ReprVec
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:137-138"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
namespace ReprVec
def setLookHave (r : ByteArray) (set : LookSet → LookSet) : ByteArray :=
  (set (ReprSlice.lookHave r)).writeRepr r 1
end ReprVec
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:140-141"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
namespace ReprVec
def setLookNeed (r : ByteArray) (set : LookSet → LookSet) : ByteArray :=
  (set (ReprSlice.lookNeed r)).writeRepr r 5
end ReprVec
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:167-170"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
namespace ReprVec
/-- `add_nfa_state_id`: append the delta from `prev`; returns the buffer and the new `prev`. -/
def addNfaStateId (r : ByteArray) (prev sid : StateID) : ByteArray × StateID :=
  let delta := sid.asU32.toInt32 - prev.asU32.toInt32
  (writeVari32 r delta, sid)
end ReprVec
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:176-178"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
/-- A finished DFA state, as bytes. Two states are equal when their bytes are. -/
structure State where
  bytes : ByteArray
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:188-190"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
/-- A builder taking match pattern IDs and flags. -/
structure StateBuilderMatches where
  bytes : ByteArray
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:192-195"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
/-- A builder taking NFA state IDs. -/
structure StateBuilderNFA where
  repr : ByteArray
  prevNfaStateId : StateID
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:215-216"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
namespace StateBuilderMatches
def setIsFromWord (self : StateBuilderMatches) : StateBuilderMatches :=
  ⟨ReprVec.setIsFromWord self.bytes⟩
end StateBuilderMatches
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:218-219"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
namespace StateBuilderMatches
def setIsHalfCrlf (self : StateBuilderMatches) : StateBuilderMatches :=
  ⟨ReprVec.setIsHalfCrlf self.bytes⟩
end StateBuilderMatches
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:223-224"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
namespace StateBuilderMatches
def setLookHave (self : StateBuilderMatches) (set : LookSet → LookSet) : StateBuilderMatches :=
  ⟨ReprVec.setLookHave self.bytes set⟩
end StateBuilderMatches
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:233-233"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
namespace StateBuilderNFA
def toState (self : StateBuilderNFA) : State := ⟨self.repr⟩
end StateBuilderNFA
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:237-237"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
namespace StateBuilderNFA
def lookNeed (self : StateBuilderNFA) : LookSet := ReprSlice.lookNeed self.repr
end StateBuilderNFA
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:239-240"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
namespace StateBuilderNFA
def setLookHave (self : StateBuilderNFA) (set : LookSet → LookSet) : StateBuilderNFA :=
  { self with repr := ReprVec.setLookHave self.repr set }
end StateBuilderNFA
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:242-243"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
namespace StateBuilderNFA
def setLookNeed (self : StateBuilderNFA) (set : LookSet → LookSet) : StateBuilderNFA :=
  { self with repr := ReprVec.setLookNeed self.repr set }
end StateBuilderNFA
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:245-247"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
namespace StateBuilderNFA
def addNfaStateId (self : StateBuilderNFA) (sid : StateID) : StateBuilderNFA :=
  let (repr, prev) := ReprVec.addNfaStateId self.repr self.prevNfaStateId sid
  { repr, prevNfaStateId := prev }
end StateBuilderNFA
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:257-257"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
namespace State
def isMatch (self : State) : Bool := ReprSlice.isMatch self.bytes
end State
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:258-258"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
namespace State
def isFromWord (self : State) : Bool := ReprSlice.isFromWord self.bytes
end State
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:259-259"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
namespace State
def isHalfCrlf (self : State) : Bool := ReprSlice.isHalfCrlf self.bytes
end State
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:260-260"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
namespace State
def lookHave (self : State) : LookSet := ReprSlice.lookHave self.bytes
end State
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:261-261"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
namespace State
def lookNeed (self : State) : LookSet := ReprSlice.lookNeed self.bytes
end State
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:265-266"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
namespace State
def matchPatternIds (self : State) : Option (Array PatternID) :=
  ReprSlice.matchPatternIds self.bytes
end State
end Determinize
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Determinize/State.lean:269-269"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Determinize
open Leangrep.RegexAutomata (PatternID StateID)
open RegexSyntax.Hir (LookSet)
namespace State
def iterNfaStateIds (self : State) : Array StateID := ReprSlice.iterNfaStateIds self.bytes
end State
end Determinize
end Util
end RegexAutomata
end Leangrep
end
