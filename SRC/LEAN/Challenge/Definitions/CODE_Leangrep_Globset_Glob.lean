import Challenge.Definitions.CODE_Leangrep_Globset_Api

-- copied from "CODE/Leangrep/Globset/Glob.lean:36-46"
section
namespace Leangrep
namespace Globset
/-- One element of a parsed glob. -/
inductive Token where
  | literal (c : Char)
  | any
  | zeroOrMore
  | recursivePrefix
  | recursiveSuffix
  | recursiveZeroOrMore
  | «class» (negated : Bool) (ranges : Array (Char × Char))
  | alternates (alts : Array (Array Token))
  deriving BEq, Repr, Inhabited
end Globset
end Leangrep
end

-- copied from "CODE/Leangrep/Globset/Glob.lean:48-54"
section
namespace Leangrep
namespace Globset
/-- A parsed glob: the text as written, its regex, its options and its tokens. -/
structure Glob where
  glob : String
  re : String
  opts : GlobOptions
  tokens : Array Token
  deriving Repr, Inhabited
end Globset
end Leangrep
end

-- copied from "CODE/Leangrep/Globset/Glob.lean:307-311"
section
namespace Leangrep
namespace Globset
/-- The characters of `ts` as a string, when every token is a literal. -/
def literalString (ts : Array Token) : Option String :=
  ts.foldlM (init := "") fun lit t => match t with
    | .literal c => some (lit.push c)
    | _ => none
end Globset
end Leangrep
end

-- copied from "CODE/Leangrep/Globset/Glob.lean:313-317"
section
namespace Leangrep
namespace Globset
/-- `Glob::literal`: the glob as a literal, when it must match an entire path exactly. -/
def Glob.literal (g : Glob) : Option String := do
  guard !g.opts.caseInsensitive
  let lit ← literalString g.tokens
  if lit.isEmpty then none else some lit
end Globset
end Leangrep
end
