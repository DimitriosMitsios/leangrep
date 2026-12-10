-- copied from "CODE/Leangrep/RegexSyntax/Unicode.lean:31-34"
section
namespace Leangrep
namespace RegexSyntax
/-- `is_word_byte`: whether `b` is in `[_0-9a-zA-Z]`. -/
def isWordByte (b : UInt8) : Bool :=
  b == '_'.toUInt8 || ('0'.toUInt8 ≤ b && b ≤ '9'.toUInt8) ||
    ('a'.toUInt8 ≤ b && b ≤ 'z'.toUInt8) || ('A'.toUInt8 ≤ b && b ≤ 'Z'.toUInt8)
end RegexSyntax
end Leangrep
end
