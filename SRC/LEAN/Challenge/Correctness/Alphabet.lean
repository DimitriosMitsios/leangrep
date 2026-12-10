import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Alphabet
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Wire

-- statement from "PROOF/LeangrepProofs/RegexAutomata/Util/Alphabet.lean:389-403"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Alphabet
namespace ByteSet
open Wire
/-- Comparing two 256-bit byte sets with `==` gives the same answer as comparing the numbers whose bits are their members. -/
theorem beq_eq (a b : ByteSet) : (a == b) = (a.toNat == b.toNat) := sorry
end ByteSet
end Alphabet
end Util
end RegexAutomata
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexAutomata/Util/Alphabet.lean:487-510"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Alphabet
namespace ByteSet
open Wire
/-- Reading a byte set from serialized bytes gives, as a 256-bit number, exactly this: check that 32 bytes are available, read a 128-bit low half at the offset, read a 128-bit high half at the same offset (as the ported Rust code does), and combine them; errors are the same. -/
theorem fromBytes_toNat (slice : ByteArray) (off : Nat) :
    (ByteSet.fromBytes slice off).map (fun p => (p.1.toNat, p.2)) =
      (do
        checkSliceLen slice off 32 "byte set"
        let (low, nr1) ← tryReadU128 slice off "byte set low bucket"
        let (high, nr2) ← tryReadU128 slice off "byte set high bucket"
        return (low ||| (high <<< 128), nr1 + nr2)) := sorry
end ByteSet
end Alphabet
end Util
end RegexAutomata
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexAutomata/Util/Alphabet.lean:453-455"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Alphabet
namespace ByteSet
open Wire
/-- Converting a byte set to the number whose bits are its members and back gives the same set. -/
theorem ofNat_toNat (s : ByteSet) : ByteSet.ofNat s.toNat = s := sorry
end ByteSet
end Alphabet
end Util
end RegexAutomata
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexAutomata/Util/Alphabet.lean:191-195"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Alphabet
namespace ByteSet
open Wire
/-- Adding a byte to a byte set sets exactly that byte's bit in the set's number and leaves the other bits unchanged. -/
theorem toNat_add (s : ByteSet) (b : UInt8) : (s.add b).toNat = s.toNat ||| (1 <<< b.toNat) := sorry
end ByteSet
end Alphabet
end Util
end RegexAutomata
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/RegexAutomata/Util/Alphabet.lean:299-322"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Alphabet
namespace ByteSet
open Wire
/-- Removing a byte from a byte set clears exactly that byte's bit in the set's number if it was set, and leaves the set unchanged otherwise. -/
theorem toNat_remove (s : ByteSet) (b : UInt8) :
    (s.remove b).toNat = if s.toNat.testBit b.toNat then s.toNat - (1 <<< b.toNat) else s.toNat := sorry
end ByteSet
end Alphabet
end Util
end RegexAutomata
end Leangrep
end
