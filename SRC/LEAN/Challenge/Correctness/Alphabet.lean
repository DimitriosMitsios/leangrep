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
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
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
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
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
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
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
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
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
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem toNat_remove (s : ByteSet) (b : UInt8) :
    (s.remove b).toNat = if s.toNat.testBit b.toNat then s.toNat - (1 <<< b.toNat) else s.toNat := sorry
end ByteSet
end Alphabet
end Util
end RegexAutomata
end Leangrep
end
