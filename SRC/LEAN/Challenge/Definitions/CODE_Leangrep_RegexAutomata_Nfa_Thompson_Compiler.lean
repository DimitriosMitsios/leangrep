import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Nfa_Thompson_Map
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Nfa_Thompson_Nfa
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Primitives
import Challenge.Definitions.CODE_Leangrep_RegexSyntax_Utf8

-- copied from "CODE/Leangrep/RegexAutomata/Nfa/Thompson/Compiler.lean:192-196"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open RegexSyntax (Hir )
open RegexSyntax.Utf8 (Utf8Range )
open RegexSyntax.Hir (Look ClassBytes ClassUnicode)
open Util.Look (LookMatcher)
namespace Compiler
/-- The last transition of a node, whose target is not known until the node is compiled. -/
structure Utf8LastTransition where
  start : UInt8
  «end» : UInt8
  deriving Inhabited
end Compiler
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Nfa/Thompson/Compiler.lean:198-202"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open RegexSyntax (Hir )
open RegexSyntax.Utf8 (Utf8Range )
open RegexSyntax.Hir (Look ClassBytes ClassUnicode)
open Util.Look (LookMatcher)
namespace Compiler
/-- A node of the open branch. -/
structure Utf8Node where
  trans : Array Transition := #[]
  last : Option Utf8LastTransition := none
  deriving Inhabited
end Compiler
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Nfa/Thompson/Compiler.lean:204-208"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open RegexSyntax (Hir )
open RegexSyntax.Utf8 (Utf8Range )
open RegexSyntax.Hir (Look ClassBytes ClassUnicode)
open Util.Look (LookMatcher)
namespace Compiler
/-- Close the last transition, to `next`. -/
def Utf8Node.setLastTransition (self : Utf8Node) (next : StateID) : Utf8Node :=
  match self.last with
  | some last => { trans := self.trans.push { start := last.start, «end» := last.end, next } }
  | none => self
end Compiler
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Nfa/Thompson/Compiler.lean:210-216"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open RegexSyntax (Hir )
open RegexSyntax.Utf8 (Utf8Range )
open RegexSyntax.Hir (Look ClassBytes ClassUnicode)
open Util.Look (LookMatcher)
namespace Compiler
/-- Rust's `Utf8Compiler` with its `Utf8State` (`compiled`, `uncompiled`) inlined: Rust keeps
the state in the `Compiler` only to reuse its allocations from one class to the next. -/
structure Utf8Compiler where
  compiled : Utf8BoundedMap
  uncompiled : Array Utf8Node
  /-- The state every sequence ends at. -/
  target : StateID
end Compiler
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Nfa/Thompson/Compiler.lean:236-238"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open RegexSyntax (Hir )
open RegexSyntax.Utf8 (Utf8Range )
open RegexSyntax.Hir (Look ClassBytes ClassUnicode)
open Util.Look (LookMatcher)
namespace Compiler
namespace Utf8Compiler
def topLastFreeze (self : Utf8Compiler) (next : StateID) : Utf8Compiler :=
  let uncompiled := self.uncompiled.modify (self.uncompiled.size - 1) (·.setLastTransition next)
  { self with uncompiled }
end Utf8Compiler
end Compiler
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Nfa/Thompson/Compiler.lean:249-256"
section
namespace Leangrep
namespace RegexAutomata
namespace Nfa
namespace Thompson
open RegexSyntax (Hir )
open RegexSyntax.Utf8 (Utf8Range )
open RegexSyntax.Hir (Look ClassBytes ClassUnicode)
open Util.Look (LookMatcher)
namespace Compiler
namespace Utf8Compiler
/-- Open a branch for `ranges` below the deepest node. -/
def addSuffix (self : Utf8Compiler) (ranges : Subarray Utf8Range) : Utf8Compiler := Id.run do
  let first := ranges[0]!
  let mut uncompiled := self.uncompiled.modify (self.uncompiled.size - 1)
    fun n => { n with last := some { start := first.start, «end» := first.end } }
  for r in ranges.drop 1 do
    uncompiled := uncompiled.push { last := some { start := r.start, «end» := r.end } }
  return { self with uncompiled }
end Utf8Compiler
end Compiler
end Thompson
end Nfa
end RegexAutomata
end Leangrep
end
