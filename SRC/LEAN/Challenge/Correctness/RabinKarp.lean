import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Packed_RabinKarp
import Challenge.Definitions.PROOF_LeangrepProofs_AhoCorasick_Packed_RabinKarp

-- statement from "PROOF/LeangrepProofs/AhoCorasick/Packed/RabinKarp.lean:1128-1129"
section
namespace Leangrep
namespace AhoCorasick
namespace Packed
open RabinKarp
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem offsetGroups_eq (patterns : Array ByteArray) (k : Nat) :
    offsetGroups patterns k = groupsOf patterns k patterns.size := sorry
end Packed
end AhoCorasick
end Leangrep
end
