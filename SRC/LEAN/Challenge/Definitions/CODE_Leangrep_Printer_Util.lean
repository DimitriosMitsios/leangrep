-- copied from "CODE/Leangrep/Printer/Util.lean:85-88"
section
namespace Leangrep
namespace Printer
-- (open dropped: names nothing in the Challenge)
-- (open dropped: names nothing in the Challenge)
/-- A path ready for printing: its bytes, with the separator replaced if asked. -/
structure PrinterPath where
  bytes : ByteArray
  deriving BEq, Inhabited
end Printer
end Leangrep
end

-- copied from "CODE/Leangrep/Printer/Util.lean:100-100"
section
namespace Leangrep
namespace Printer
-- (open dropped: names nothing in the Challenge)
-- (open dropped: names nothing in the Challenge)
namespace PrinterPath
def asBytes (self : PrinterPath) : ByteArray := self.bytes
end PrinterPath
end Printer
end Leangrep
end
