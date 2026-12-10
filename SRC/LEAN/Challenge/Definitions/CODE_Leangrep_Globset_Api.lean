-- copied from "CODE/Leangrep/Globset/Api.lean:22-33"
section
namespace Leangrep
namespace Globset
/-- The options of `GlobBuilder`, with Rust's defaults. -/
structure GlobOptions where
  caseInsensitive : Bool := false
  /-- Wildcards do not match `/`: `*` matches within one path component. -/
  literalSeparator : Bool := false
  /-- `\` escapes the next character. Rust's default is `!is_separator('\\')`. -/
  backslashEscape : Bool := true
  /-- `{,a}` matches both the empty string and `a`. -/
  emptyAlternates : Bool := false
  /-- An unclosed `[` is a literal `[` instead of an error. -/
  allowUnclosedClass : Bool := false
  deriving BEq, Repr, Inhabited
end Globset
end Leangrep
end
