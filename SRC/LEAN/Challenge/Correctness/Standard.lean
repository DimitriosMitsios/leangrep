import Challenge.Definitions.CODE_Leangrep_Printer_Api
import Challenge.Definitions.CODE_Leangrep_Printer_Util
import Challenge.Definitions.PROOF_LeangrepProofs_Printer_Standard

-- statement from "PROOF/LeangrepProofs/Printer/Standard.lean:26-26"
section
namespace Leangrep
namespace Printer
-- (open dropped: names nothing in the Challenge)
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem except_ok_bind {ε α β : Type} (a : α) (f : α → Except ε β) : (Except.ok a >>= f) = f a := sorry
end Printer
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/Printer/Standard.lean:28-28"
section
namespace Leangrep
namespace Printer
-- (open dropped: names nothing in the Challenge)
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem except_pure_bind {ε α β : Type} (a : α) (f : α → Except ε β) : (Except.pure a >>= f) = f a := sorry
end Printer
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/Printer/Standard.lean:412-414"
section
namespace Leangrep
namespace Printer
-- (open dropped: names nothing in the Challenge)
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem plainPathPrefix_isEmpty (cfg : StandardConfig) (path : Option PrinterPath)
    (h : (plainPathPrefix cfg path).isEmpty = true) : plainPathPrefix cfg path = .empty := sorry
end Printer
end Leangrep
end

-- statement from "PROOF/LeangrepProofs/Printer/Standard.lean:85-85"
section
namespace Leangrep
namespace Printer
-- (open dropped: names nothing in the Challenge)
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem push_empty_eq_mk (t : UInt8) : ByteArray.empty.push t = ByteArray.mk #[t] := sorry
end Printer
end Leangrep
end
