import Challenge.Definitions.CODE_Leangrep_Memchr

-- copied from "CODE/Leangrep/Searcher/Lines.lean:25-31"
section
namespace Leangrep
namespace Searcher
open Leangrep.Memchr (memchr memrchr)
/-- An explicit iterator over the lines of `bytes[pos..end]`: the caller passes the same bytes
to every `next`. Lines include their terminator and are never empty. -/
structure LineStep where
  lineTerm : UInt8
  pos : Nat
  «end» : Nat
  deriving BEq, Repr
end Searcher
end Leangrep
end

-- copied from "CODE/Leangrep/Searcher/Lines.lean:37-44"
section
namespace Leangrep
namespace Searcher
open Leangrep.Memchr (memchr memrchr)
namespace LineStep
/-- The start and end of the next line, terminator included. -/
@[inline]
def next (self : LineStep) (bytes : ByteArray) : Option ((Nat × Nat) × LineStep) :=
  match memchr self.lineTerm bytes self.pos self.end with
  | none =>
    if self.pos < self.end then some ((self.pos, self.end), { self with pos := self.end })
    else none
  | some i => some ((self.pos, i + 1), { self with pos := i + 1 })
end LineStep
end Searcher
end Leangrep
end
