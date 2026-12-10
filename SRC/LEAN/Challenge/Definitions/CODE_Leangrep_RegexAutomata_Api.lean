import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Search

-- copied from "CODE/Leangrep/RegexAutomata/Api.lean:43-77"
section
namespace Leangrep
namespace RegexAutomata
/-- `meta::Config`, each field at the value Rust's getter returns by default. -/
structure Config where
  matchKind : MatchKind := .leftmostFirst
  /-- Forbid empty matches that split a UTF-8 encoded code point. -/
  utf8Empty : Bool := true
  /-- Extract prefix literals for a prefilter, or for the `Pre` strategy when they are the
  whole regex (P12.5). -/
  autoPrefilter : Bool := true
  /-- Maximum NFA size in bytes; `none` for no limit. -/
  nfaSizeLimit : Option Nat := some (10 * (1 <<< 20))
  /-- Ignored (no one-pass DFA). -/
  onepassSizeLimit : Option Nat := some (1 <<< 20)
  /-- The capacity in bytes of each lazy DFA cache (one for the forward and one for the reverse DFA,
  in every `Cache`), by Rust's accounting (`Hybrid.Cache.memoryUsage`). A value below the larger of
  the two NFAs' minimum capacities builds no lazy DFA, and `Core` goes on without it
  (`meta/wrappers.rs:588-612`); grep-regex passes `--dfa-size-limit` here. -/
  hybridCacheCapacity : Nat := 2 * (1 <<< 20)
  /-- Build a lazy DFA for `Core` (`Hybrid`, `meta/wrappers.rs`), which a search tries before the
  PikeVM. It is not built when the NFA is too big for the capacity. -/
  hybrid : Bool := true
  /-- Ignored. -/
  dfa : Bool := true
  /-- Ignored. -/
  dfaSizeLimit : Option Nat := some (40 * (1 <<< 10))
  /-- Ignored. -/
  dfaStateLimit : Option Nat := some 30
  /-- Ignored. -/
  onepass : Bool := true
  /-- Ignored (the bounded backtracker is Phase 12). -/
  backtrack : Bool := true
  /-- Use the NFA's byte classes in the lazy DFA (`byte_classes`; one class for each byte when off). -/
  byteClasses : Bool := true
  /-- The byte that `(?m:^)` and `(?m:$)` treat as a line terminator in the NFA. -/
  lineTerminator : UInt8 := '\n'.toUInt8
  deriving BEq, Repr, Inhabited
end RegexAutomata
end Leangrep
end
