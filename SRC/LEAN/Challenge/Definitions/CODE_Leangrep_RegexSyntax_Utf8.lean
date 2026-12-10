-- copied from "CODE/Leangrep/RegexSyntax/Utf8.lean:26-27"
section
namespace Leangrep
namespace RegexSyntax
namespace Utf8
/-- `MAX_UTF8_BYTES`. -/
def MAX_UTF8_BYTES : Nat := 4
end Utf8
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Utf8.lean:29-33"
section
namespace Leangrep
namespace RegexSyntax
namespace Utf8
/-- `Utf8Range`: a single inclusive range of UTF-8 bytes. -/
structure Utf8Range where
  start : UInt8
  «end» : UInt8
  deriving BEq, Repr, Inhabited, Ord
end Utf8
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Utf8.lean:131-136"
section
namespace Leangrep
namespace RegexSyntax
namespace Utf8
/-- `max_scalar_value`: the largest scalar value encoded in `nbytes` bytes. -/
def maxScalarValue : Nat → UInt32
  | 1 => 0x007F
  | 2 => 0x07FF
  | 3 => 0xFFFF
  | _ => 0x0010_FFFF
end Utf8
end RegexSyntax
end Leangrep
end
