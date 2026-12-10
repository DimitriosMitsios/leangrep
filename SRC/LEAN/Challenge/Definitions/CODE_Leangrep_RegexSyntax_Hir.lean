import Challenge.Definitions.CODE_Leangrep_RegexSyntax_Hir_Interval

-- copied from "CODE/Leangrep/RegexSyntax/Hir.lean:81-84"
section
namespace Leangrep
namespace RegexSyntax
/-- A literal: zero or more bytes matched exactly. -/
structure Hir.Literal where
  bytes : ByteArray
  deriving BEq, Inhabited
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir.lean:88-92"
section
namespace Leangrep
namespace RegexSyntax
/-- A closed range of scalar values; `new` keeps `start ≤ end`. Ordered by start, then end. -/
structure Hir.ClassUnicodeRange where
  start : Char
  «end» : Char
  deriving BEq, Repr, Ord
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir.lean:94-95"
section
namespace Leangrep
namespace RegexSyntax
/-- Rust's `Default`: the range `'\0'..='\0'`. -/
instance : Inhabited Hir.ClassUnicodeRange := ⟨⟨'\x00', '\x00'⟩⟩
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir.lean:105-105"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
namespace ClassUnicodeRange
instance : Interval ClassUnicodeRange Char := ⟨(·.start), (·.end), fun start «end» => { start, «end» }⟩
end ClassUnicodeRange
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir.lean:109-113"
section
namespace Leangrep
namespace RegexSyntax
/-- A closed range of bytes; `new` keeps `start ≤ end`. Ordered by start, then end. -/
structure Hir.ClassBytesRange where
  start : UInt8
  «end» : UInt8
  deriving BEq, Repr, Ord, Inhabited
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir.lean:123-123"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
namespace ClassBytesRange
instance : Interval ClassBytesRange UInt8 := ⟨(·.start), (·.end), fun start «end» => { start, «end» }⟩
end ClassBytesRange
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir.lean:139-142"
section
namespace Leangrep
namespace RegexSyntax
/-- A set of scalar values. -/
structure Hir.ClassUnicode where
  set : IntervalSet ClassUnicodeRange
  deriving BEq, Repr, Inhabited
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir.lean:146-149"
section
namespace Leangrep
namespace RegexSyntax
/-- A set of bytes. -/
structure Hir.ClassBytes where
  set : IntervalSet ClassBytesRange
  deriving BEq, Repr, Inhabited
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir.lean:153-157"
section
namespace Leangrep
namespace RegexSyntax
/-- A character class, over scalar values or over bytes. May be empty (matches nothing). -/
inductive Hir.Class where
  | unicode (cls : ClassUnicode)
  | bytes (cls : ClassBytes)
  deriving BEq, Repr, Inhabited
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir.lean:268-294"
section
namespace Leangrep
namespace RegexSyntax
/-- A look-around assertion. Each has a distinct bit, given by `asRepr`. -/
inductive Hir.Look where
  /-- Start of the haystack. -/
  | start
  /-- End of the haystack. -/
  | «end»
  /-- Start of a line (after `\n`) or of the haystack. -/
  | startLF
  /-- End of a line (before `\n`) or of the haystack. -/
  | endLF
  /-- Start of a line, CRLF-aware. -/
  | startCRLF
  /-- End of a line, CRLF-aware. -/
  | endCRLF
  | wordAscii
  | wordAsciiNegate
  | wordUnicode
  | wordUnicodeNegate
  | wordStartAscii
  | wordEndAscii
  | wordStartUnicode
  | wordEndUnicode
  | wordStartHalfAscii
  | wordEndHalfAscii
  | wordStartHalfUnicode
  | wordEndHalfUnicode
  deriving BEq, Repr, Inhabited
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir.lean:325-344"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
namespace Look
/-- The assertion's bit: `1 <<< i` for the `i`th variant (the Rust discriminant). -/
def asRepr : Look → UInt32
  | .start => 0x1
  | .end => 0x2
  | .startLF => 0x4
  | .endLF => 0x8
  | .startCRLF => 0x10
  | .endCRLF => 0x20
  | .wordAscii => 0x40
  | .wordAsciiNegate => 0x80
  | .wordUnicode => 0x100
  | .wordUnicodeNegate => 0x200
  | .wordStartAscii => 0x400
  | .wordEndAscii => 0x800
  | .wordStartUnicode => 0x1000
  | .wordEndUnicode => 0x2000
  | .wordStartHalfAscii => 0x4000
  | .wordEndHalfAscii => 0x8000
  | .wordStartHalfUnicode => 0x10000
  | .wordEndHalfUnicode => 0x20000
end Look
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir.lean:372-375"
section
namespace Leangrep
namespace RegexSyntax
/-- A set of look-around assertions, as a bitset indexed by `Look.asRepr`. -/
structure Hir.LookSet where
  bits : UInt32
  deriving BEq, Repr, Inhabited
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir.lean:379-379"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
namespace LookSet
def empty : LookSet := ⟨0⟩
end LookSet
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir.lean:381-381"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
namespace LookSet
def insert (self : LookSet) (look : Look) : LookSet := ⟨self.bits ||| look.asRepr⟩
end LookSet
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir.lean:392-393"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
namespace LookSet
@[inline]
def isEmpty (self : LookSet) : Bool := self.bits == 0
end LookSet
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir.lean:394-394"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
namespace LookSet
def contains (self : LookSet) (look : Look) : Bool := self.bits &&& look.asRepr != 0
end LookSet
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir.lean:396-397"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
namespace LookSet
def containsAnchorHaystack (self : LookSet) : Bool :=
  self.contains .start || self.contains .end
end LookSet
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir.lean:398-400"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
namespace LookSet
def containsAnchorLine (self : LookSet) : Bool :=
  self.contains .startLF || self.contains .endLF || self.contains .startCRLF
    || self.contains .endCRLF
end LookSet
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir.lean:405-406"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
namespace LookSet
def containsAnchorCrlf (self : LookSet) : Bool :=
  self.contains .startCRLF || self.contains .endCRLF
end LookSet
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir.lean:407-410"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
namespace LookSet
def containsWordUnicode (self : LookSet) : Bool :=
  self.contains .wordUnicode || self.contains .wordUnicodeNegate
    || self.contains .wordStartUnicode || self.contains .wordEndUnicode
    || self.contains .wordStartHalfUnicode || self.contains .wordEndHalfUnicode
end LookSet
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir.lean:411-414"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
namespace LookSet
def containsWordAscii (self : LookSet) : Bool :=
  self.contains .wordAscii || self.contains .wordAsciiNegate
    || self.contains .wordStartAscii || self.contains .wordEndAscii
    || self.contains .wordStartHalfAscii || self.contains .wordEndHalfAscii
end LookSet
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir.lean:415-415"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
namespace LookSet
def containsWord (self : LookSet) : Bool := self.containsWordUnicode || self.containsWordAscii
end LookSet
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir.lean:434-450"
section
namespace Leangrep
namespace RegexSyntax
/-- Facts about an HIR computed when it is built (Rust `PropertiesI`). -/
structure Hir.Properties where
  /-- Length in bytes of the shortest match; `none` if nothing matches. -/
  minimumLen : Option Nat
  /-- Length in bytes of the longest match; `none` if unbounded or nothing matches. -/
  maximumLen : Option Nat
  lookSet : LookSet
  lookSetPrefix : LookSet
  lookSetSuffix : LookSet
  lookSetPrefixAny : LookSet
  lookSetSuffixAny : LookSet
  utf8 : Bool
  explicitCapturesLen : Nat
  staticExplicitCapturesLen : Option Nat
  literal : Bool
  alternationLiteral : Bool
  deriving BEq, Repr, Inhabited
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir.lean:455-455"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
namespace Properties
def isAlternationLiteral (self : Properties) : Bool := self.alternationLiteral
end Properties
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir.lean:478-518"
section
namespace Leangrep
namespace RegexSyntax
open Hir in
mutual

/-- A high-level intermediate representation of a regex: a kind plus its properties. -/
structure Hir where
  kind : Hir.HirKind
  props : Properties


/-- What kind of expression an `Hir` is. -/
inductive Hir.HirKind where
  /-- Matches the empty string, and so everything. -/
  | empty
  | literal (lit : Literal)
  | «class» (cls : Class)
  | look (look : Look)
  | repetition (rep : Hir.Repetition)
  | capture (cap : Hir.Capture)
  /-- At least two sub-expressions, matched one after the other. -/
  | concat (subs : Array Hir)
  /-- At least two sub-expressions; the leftmost match is preferred. -/
  | alternation (subs : Array Hir)


/-- A repetition. `?`, `*` and `+` become `{0,1}`, `{0,}` and `{1,}`; `max = none` means no
upper bound. -/
structure Hir.Repetition where
  min : UInt32
  max : Option UInt32
  greedy : Bool
  sub : Hir


/-- A capturing group. -/
structure Hir.Capture where
  index : UInt32
  name : Option String
  sub : Hir


end
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir.lean:584-589"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
namespace Properties
/-- An empty regex. -/
def empty : Properties := {
  minimumLen := some 0, maximumLen := some 0, lookSet := .empty, lookSetPrefix := .empty,
  lookSetSuffix := .empty, lookSetPrefixAny := .empty, lookSetSuffixAny := .empty,
  utf8 := true, explicitCapturesLen := 0, staticExplicitCapturesLen := some 0,
  literal := false, alternationLiteral := false }
end Properties
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir.lean:671-672"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
/-- The empty regex: matches the empty string, and so everywhere. -/
def empty : Hir := ⟨.empty, Properties.empty⟩
end Hir
end RegexSyntax
end Leangrep
end

-- copied from "CODE/Leangrep/RegexSyntax/Hir.lean:674-674"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
instance : Inhabited Hir := ⟨empty⟩
end Hir
end RegexSyntax
end Leangrep
end
