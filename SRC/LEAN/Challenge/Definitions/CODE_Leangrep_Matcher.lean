-- copied from "CODE/Leangrep/Matcher.lean:89-94"
section
namespace Leangrep
/-- A line terminator: any single byte, or `\r\n`. -/
inductive Matcher.LineTerminator where
  | byte (b : UInt8)
  /-- `\r\n`; consumers may also treat a lone `\n` as a terminator. -/
  | crlf
  deriving BEq, DecidableEq, Hashable, Repr
end Leangrep
end

-- copied from "CODE/Leangrep/Matcher.lean:110-113"
section
namespace Leangrep
namespace Matcher
namespace LineTerminator
/-- The terminator's bytes: one byte, or `\r\n`. -/
def asBytes : LineTerminator → ByteArray
  | .byte b => ByteArray.empty.push b
  | .crlf => "\r\n".toUTF8
end LineTerminator
end Matcher
end Leangrep
end
