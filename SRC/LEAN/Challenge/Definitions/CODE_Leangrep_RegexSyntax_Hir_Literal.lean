-- copied from "CODE/Leangrep/RegexSyntax/Hir/Literal.lean:72-77"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
namespace Literal
/-- A single literal extracted from an HIR: its bytes, and whether it is exact (untrimmed,
so it may still be extended, and leads to a match state if exact after the whole HIR). -/
structure Literal where
  bytes : ByteArray
  exact : Bool
  deriving Inhabited
end Literal
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir/Literal.lean:81-81"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
namespace Literal
namespace Literal
instance : BEq Literal := ⟨fun a b => a.exact == b.exact && a.bytes.data == b.bytes.data⟩
end Literal
end Literal
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir/Literal.lean:98-106"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
namespace Literal
namespace Literal
/-- The `Debug` form: `E("foo")` or `I("foo")`, bytes outside printable ASCII as `\xNN`. -/
instance : Repr Literal where
  reprPrec l _ :=
    let hex (n : Nat) := String.ofList (Nat.toDigits 16 n)
    let body := l.bytes.foldl (init := "") fun s b =>
      if b == 0x22 || b == 0x5C then s ++ "\\" ++ (Char.ofNat b.toNat).toString
      else if 0x20 ≤ b && b < 0x7F then s.push (Char.ofNat b.toNat)
      else s ++ "\\x" ++ (if b < 16 then "0" else "") ++ hex b.toNat
    s!"{if l.exact then "E" else "I"}(\"{body}\")"
end Literal
end Literal
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir/Literal.lean:213-218"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
namespace Literal
/-- A sequence of literals: a union in which order matters (preference order). `none` is
the infinite sequence (any literal); `some #[]` the empty one (never matches), distinct from
`some #[E("")]` (matches everywhere). -/
structure Seq where
  literals : Option (Array Literal)
  deriving BEq, Inhabited
end Literal
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir/Literal.lean:222-225"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
namespace Literal
namespace Seq
instance : Repr Seq where
  reprPrec s _ := match s.literals with
    | none => "Seq[∞]"
    | some lits => "Seq[" ++ ", ".intercalate (lits.toList.map (toString ∘ repr)) ++ "]"
end Seq
end Literal
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir/Literal.lean:231-235"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
namespace Literal
namespace Seq
/-- Push `lit` at the end, unless the sequence is infinite or ends with `lit` already. -/
def push (self : Seq) (lit : Literal) : Seq :=
  match self.literals with
  | none => self
  | some lits => if lits.back? == some lit then self else ⟨some (lits.push lit)⟩
end Seq
end Literal
end Hir
end RegexSyntax
end Leangrep
end
