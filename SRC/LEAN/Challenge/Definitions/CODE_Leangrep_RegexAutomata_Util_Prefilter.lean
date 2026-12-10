import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Ahocorasick
import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Dfa
import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Nfa_Noncontiguous
import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Packed_RabinKarp
import Challenge.Definitions.CODE_Leangrep_Memchr

-- copied from "CODE/Leangrep/RegexAutomata/Util/Prefilter.lean:48-66"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Prefilter
/-- The prefilter chosen for a set of needles. -/
inductive Choice where
  /-- `Memchr`: one needle of one byte. -/
  | memchr (b1 : UInt8)
  /-- `Memchr2`: two needles of one byte. -/
  | memchr2 (b1 b2 : UInt8)
  /-- `Memchr3`: three needles of one byte. -/
  | memchr3 (b1 b2 b3 : UInt8)
  /-- `Memmem`: one needle. -/
  | memmem (finder : Memchr.memmem.Finder)
  /-- `ByteSet`: any number of needles of one byte; `set[b]` is 1 for each needle byte. -/
  | byteSet (set : ByteArray)
  /-- Several needles, one longer than a byte: Rabin-Karp over the shortest needle's length.
  `skip` is the skip scan's table (P13.8): `find` uses it when it is there. -/
  | rabinKarp (rk : AhoCorasick.Packed.RabinKarp) (skip : Option AhoCorasick.Packed.RabinKarp.Skip)
  /-- Several needles searched by Aho-Corasick (P18.6h-prep): `ac` finds, `rk` (the Rabin-Karp built from
  the same needles) answers `prefix`, as it does for `.rabinKarp`. Only `Choice.fromRabinKarp` builds it. -/
  | ahoCorasick (ac : AhoCorasick.AhoCorasick) (rk : AhoCorasick.Packed.RabinKarp)
  deriving Inhabited
end Prefilter
end Util
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Util/Prefilter.lean:90-112"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Prefilter
namespace Choice
open Leangrep.AhoCorasick in
/-- The Aho-Corasick searcher for the needles of an already built `rk` (P18.6h-prep; no Rust
counterpart: regex-automata's `aho_corasick.rs` builds from the needles). The two limits are
allocation guards for this optional construction only; above `maxNeedleBytes` (total needle bytes) the
choice is the rolling `.rabinKarp rk none`. The noncontiguous NFA is built once; the DFA is built only
for at most 500 needles whose `states * stride` fits `maxDfaEntries`, and otherwise the NFA itself is
searched. The defaults, 1 MiB and 4 million entries, come from the calibration of P18.6h-prep
(PROGRESS.md session 251; the byte budget was 256 KiB until P18.6i2, A-39): the largest construction
they admit peaks near 188 MB and takes about 0.5 s (`weak-1048576`), and the needle sets of the four
benchmark targets are well inside them. Every result searches and
answers `prefix` as `rk` does (`LeangrepProofs`, `Choice.fromRabinKarp_find`). `rabinKarpNew` calls it
for more than 64 needles (P18.6h). -/
def fromRabinKarp (rk : Packed.RabinKarp)
    (maxNeedleBytes : Nat := 1048576) (maxDfaEntries : Nat := 4000000) : Choice :=
  if rk.patterns.foldl (fun n p => n + p.size) 0 > maxNeedleBytes then
    .rabinKarp rk none
  else
    let nfa := Nfa.Noncontiguous.NFA.new rk.patterns
    let stride := 1 <<< Nfa.Noncontiguous.stride2 nfa.byteClasses
    if rk.patterns.size ≤ 500 && nfa.states.size * stride ≤ maxDfaEntries then
      .ahoCorasick (.dfa (DFA.fromNoncontiguous nfa)) rk
    else
      .ahoCorasick (.noncontiguous nfa) rk
end Choice
end Prefilter
end Util
end RegexAutomata
end Leangrep
end
