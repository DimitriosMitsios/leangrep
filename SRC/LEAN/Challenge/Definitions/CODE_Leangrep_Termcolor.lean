-- copied from "CODE/Leangrep/Termcolor.lean:35-40"
section
namespace Leangrep
namespace Termcolor
/-- The colours of a terminal's foreground and background. -/
inductive Color where
  | black | blue | green | red | cyan | magenta | yellow | white
  | ansi256 (c : UInt8)
  | rgb (r g b : UInt8)
  deriving Repr, Inhabited
end Termcolor
end Leangrep
end

-- copied from "CODE/Leangrep/Termcolor.lean:125-138"
section
namespace Leangrep
namespace Termcolor
/-- A colour specification. The default (`ColorSpec::new`) has no colours or styles, and
`reset` set. -/
structure ColorSpec where
  fg : Option Color := none
  bg : Option Color := none
  bold : Bool := false
  intense : Bool := false
  underline : Bool := false
  dimmed : Bool := false
  italic : Bool := false
  /-- Emit a reset code before these settings are applied. -/
  reset : Bool := true
  strikethrough : Bool := false
  deriving Repr, Inhabited
end Termcolor
end Leangrep
end
