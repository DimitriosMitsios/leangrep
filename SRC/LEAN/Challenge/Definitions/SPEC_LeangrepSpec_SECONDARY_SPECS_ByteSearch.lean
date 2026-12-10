import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Ahocorasick
import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Packed_RabinKarp
import Challenge.Definitions.CODE_Leangrep_Memchr
import Challenge.Definitions.SPEC_LeangrepSpec_Defs_AhoCorasick_Packed_RabinKarp
import Challenge.Definitions.SPEC_LeangrepSpec_Defs_Memchr

-- copied from "SPEC/LeangrepSpec/SECONDARY_SPECS/ByteSearch.lean:52-58"
section
namespace Leangrep
namespace Memchr
/--SECONDARY SPEC
leangrep's search for a byte finds exactly the first position in the search range that holds that
byte, on text whose size fits the computer's address range.
-/
def _root_.LeangrepSpec.memchr_finds_first : Prop :=
  ∀ (b : UInt8) (hay : ByteArray) (start stop i : Nat) (hsz : hay.size < USize.size),
    memchr b hay start stop = some i ↔ IsFirst (· == b) hay start (min stop hay.size) i
end Memchr
end Leangrep
end

-- copied from "SPEC/LeangrepSpec/SECONDARY_SPECS/ByteSearch.lean:64-70"
section
namespace Leangrep
namespace Memchr
/--SECONDARY SPEC
leangrep's search for a byte reports nothing exactly when the byte does not occur in the search
range, on text whose size fits the computer's address range.
-/
def _root_.LeangrepSpec.memchr_none_when_absent : Prop :=
  ∀ (b : UInt8) (hay : ByteArray) (start stop : Nat) (hsz : hay.size < USize.size),
    memchr b hay start stop = none ↔ ∀ j, start ≤ j → j < min stop hay.size → hay[j]! ≠ b
end Memchr
end Leangrep
end

-- copied from "SPEC/LeangrepSpec/SECONDARY_SPECS/ByteSearch.lean:76-83"
section
namespace Leangrep
namespace Memchr
/--SECONDARY SPEC
leangrep's search for either of two bytes finds exactly the first position in the search range that
holds one of them, on text whose size fits the computer's address range.
-/
def _root_.LeangrepSpec.memchr2_finds_first : Prop :=
  ∀ (b1 b2 : UInt8) (hay : ByteArray) (start stop i : Nat) (hsz : hay.size < USize.size),
    memchr2 b1 b2 hay start stop = some i ↔
      IsFirst (fun x => x == b1 || x == b2) hay start (min stop hay.size) i
end Memchr
end Leangrep
end

-- copied from "SPEC/LeangrepSpec/SECONDARY_SPECS/ByteSearch.lean:89-96"
section
namespace Leangrep
namespace Memchr
/--SECONDARY SPEC
leangrep's search for any of three bytes finds exactly the first position in the search range that
holds one of them, on text whose size fits the computer's address range.
-/
def _root_.LeangrepSpec.memchr3_finds_first : Prop :=
  ∀ (b1 b2 b3 : UInt8) (hay : ByteArray) (start stop i : Nat) (hsz : hay.size < USize.size),
    memchr3 b1 b2 b3 hay start stop = some i ↔
      IsFirst (fun x => x == b1 || x == b2 || x == b3) hay start (min stop hay.size) i
end Memchr
end Leangrep
end

-- copied from "SPEC/LeangrepSpec/SECONDARY_SPECS/ByteSearch.lean:102-108"
section
namespace Leangrep
namespace Memchr
/--SECONDARY SPEC
leangrep's backward search for a byte finds exactly the last position in the search range that holds
that byte, on text whose size fits the computer's address range.
-/
def _root_.LeangrepSpec.memrchr_finds_last : Prop :=
  ∀ (b : UInt8) (hay : ByteArray) (start stop i : Nat) (hsz : hay.size < USize.size),
    memrchr b hay start stop = some i ↔ IsLast (· == b) hay start (min stop hay.size) i
end Memchr
end Leangrep
end

-- copied from "SPEC/LeangrepSpec/SECONDARY_SPECS/ByteSearch.lean:114-120"
section
namespace Leangrep
namespace Memchr
/--SECONDARY SPEC
leangrep's backward search for a byte reports nothing exactly when the byte does not occur in the
search range, on text whose size fits the computer's address range.
-/
def _root_.LeangrepSpec.memrchr_none_when_absent : Prop :=
  ∀ (b : UInt8) (hay : ByteArray) (start stop : Nat) (hsz : hay.size < USize.size),
    memrchr b hay start stop = none ↔ ∀ j, start ≤ j → j < min stop hay.size → hay[j]! ≠ b
end Memchr
end Leangrep
end

-- copied from "SPEC/LeangrepSpec/SECONDARY_SPECS/ByteSearch.lean:127-137"
section
namespace Leangrep
namespace AhoCorasick
namespace AhoCorasick
open Packed Nfa.Noncontiguous
/--SECONDARY SPEC
leangrep's search for many fixed texts at once (Aho-Corasick, either kind of automaton), given at
least one text and no empty text, reports a match exactly when it is the leftmost occurrence in the
search range, and among occurrences at that position the one of the earliest text in the list.
-/
def _root_.LeangrepSpec.aho_corasick_finds_leftmost_first : Prop :=
  ∀ (kind : AhoCorasickKind) (pats : Array ByteArray) (hpos : 0 < pats.size)
      (hne : ∀ i, i < pats.size → 0 < pats[i]!.size) (hay : ByteArray) (start stop : Nat)
      (m : Match),
    (AhoCorasick.new kind pats).find hay start stop = some m ↔
      IsLeftmostFirst pats hay start (min stop hay.size) m
end AhoCorasick
end AhoCorasick
end Leangrep
end

-- copied from "SPEC/LeangrepSpec/SECONDARY_SPECS/ByteSearch.lean:144-152"
section
namespace Leangrep
namespace AhoCorasick
namespace AhoCorasick
open Packed Nfa.Noncontiguous
/--SECONDARY SPEC
leangrep's search for many fixed texts at once (Aho-Corasick), given at least one text and no empty
text, reports nothing exactly when none of the texts occurs in the search range.
-/
def _root_.LeangrepSpec.aho_corasick_none_when_absent : Prop :=
  ∀ (kind : AhoCorasickKind) (pats : Array ByteArray) (hpos : 0 < pats.size)
      (hne : ∀ i, i < pats.size → 0 < pats[i]!.size) (hay : ByteArray) (start stop : Nat),
    (AhoCorasick.new kind pats).find hay start stop = none ↔
      NoOccurrence pats hay start (min stop hay.size)
end AhoCorasick
end AhoCorasick
end Leangrep
end
