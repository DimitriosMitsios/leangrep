import Challenge.Definitions.CODE_Leangrep_Memchr
import Challenge.Definitions.SPEC_LeangrepSpec_Defs_Memchr

-- copied from "SPEC/LeangrepSpec/SPECS_FOR_HUMANS/Correctness/ByteSearch.lean:52-59"
section
namespace Leangrep
namespace Memchr
/--PRIMARY SPEC
leangrep's backward search for either of two bytes finds exactly the last position in the search
range that holds one of them, on text whose size fits the computer's address range.
-/
def _root_.LeangrepSpec.memrchr2_finds_last : Prop :=
  ∀ (b1 b2 : UInt8) (hay : ByteArray) (start stop i : Nat) (hsz : hay.size < USize.size),
    memrchr2 b1 b2 hay start stop = some i ↔
      IsLast (fun x => x == b1 || x == b2) hay start (min stop hay.size) i
end Memchr
end Leangrep
end

-- copied from "SPEC/LeangrepSpec/SPECS_FOR_HUMANS/Correctness/ByteSearch.lean:65-72"
section
namespace Leangrep
namespace Memchr
/--PRIMARY SPEC
leangrep's backward search for any of three bytes finds exactly the last position in the search
range that holds one of them, on text whose size fits the computer's address range.
-/
def _root_.LeangrepSpec.memrchr3_finds_last : Prop :=
  ∀ (b1 b2 b3 : UInt8) (hay : ByteArray) (start stop i : Nat) (hsz : hay.size < USize.size),
    memrchr3 b1 b2 b3 hay start stop = some i ↔
      IsLast (fun x => x == b1 || x == b2 || x == b3) hay start (min stop hay.size) i
end Memchr
end Leangrep
end
