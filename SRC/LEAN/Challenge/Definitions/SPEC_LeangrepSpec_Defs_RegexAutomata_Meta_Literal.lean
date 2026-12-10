import Challenge.Definitions.CODE_Leangrep_RegexSyntax_Hir

-- copied from "SPEC/LeangrepSpec/Defs/RegexAutomata/Meta/Literal.lean:16-20"
section
namespace Leangrep
namespace RegexAutomata
namespace Meta
open Leangrep.RegexSyntax Leangrep.RegexAutomata
/-- The children of a concatenation are all literals, and their stored bytes, in order, are `bs`. -/
inductive LitChildren : List Hir → List UInt8 → Prop
  | nil : LitChildren [] []
  | cons (e : Hir) (lit : Hir.Literal) (rest : List Hir) (bs : List UInt8) :
      e.kind = .literal lit → LitChildren rest bs → LitChildren (e :: rest) (lit.bytes.toList ++ bs)
end Meta
end RegexAutomata
end Leangrep
end

-- copied from "SPEC/LeangrepSpec/Defs/RegexAutomata/Meta/Literal.lean:26-33"
section
namespace Leangrep
namespace RegexAutomata
namespace Meta
open Leangrep.RegexSyntax Leangrep.RegexAutomata
/-- The alternate `alt` is a plain literal string `bs`: one literal, or a concatenation of literals.
No other shape has a derivation. It is defined by the kind of the `Hir` alone: it calls neither
`alternationLiterals` nor any function one calls. -/
inductive AltDenotes : Hir → List UInt8 → Prop
  | literal (alt : Hir) (lit : Hir.Literal) :
      alt.kind = .literal lit → AltDenotes alt lit.bytes.toList
  | concat (alt : Hir) (subs : Array Hir) (bs : List UInt8) :
      alt.kind = .concat subs → LitChildren subs.toList bs → AltDenotes alt bs
end Meta
end RegexAutomata
end Leangrep
end
