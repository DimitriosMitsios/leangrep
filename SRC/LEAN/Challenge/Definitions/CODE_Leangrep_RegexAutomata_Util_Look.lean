import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Wire
import Challenge.Definitions.CODE_Leangrep_RegexSyntax_Hir

-- copied from "CODE/Leangrep/RegexAutomata/Util/Look.lean:52-56"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Look
open RegexSyntax.Hir (Look LookSet)
/-- Decides whether look-around assertions hold. Only `(?m:^)` and `(?m:$)` depend on its
configuration, the line terminator; the CRLF-aware anchors always use `\r` and `\n`. -/
structure LookMatcher where
  lineterm : UInt8 := '\n'.toUInt8
  deriving BEq, Repr
end Look
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Look.lean:104-104"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Look
open RegexSyntax.Hir (Look LookSet)
namespace LookMatcher
open RegexSyntax
def getLineTerminator (self : LookMatcher) : UInt8 := self.lineterm
end LookMatcher
end Look
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Look.lean:270-272"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Look
open RegexSyntax.Hir (Look LookSet)
/-- `LookSet::read_repr`: the set stored as a `u32` at `off`. The caller checked the length. -/
def _root_.Leangrep.RegexSyntax.Hir.LookSet.readRepr (slice : ByteArray) (off : Nat) : LookSet :=
  ⟨Wire.readU32 slice off⟩
end Look
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Look.lean:274-280"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Look
open RegexSyntax.Hir (Look LookSet)
/-- `LookSet::write_repr`: the set as a `u32` written over the four bytes at `off`. -/
def _root_.Leangrep.RegexSyntax.Hir.LookSet.writeRepr (self : LookSet) (slice : ByteArray)
    (off : Nat) : ByteArray := Id.run do
  let mut slice := slice
  for i in [0:4] do
    slice := slice.set! (off + i) (self.bits >>> (8 * i).toUInt32).toUInt8
  return slice
end Look
end Util
end RegexAutomata
end Leangrep
end
