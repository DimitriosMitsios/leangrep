import Challenge.Definitions.CODE_Leangrep_AhoCorasick_Packed_RabinKarp
import Challenge.Definitions.PROOF_LeangrepProofs_AhoCorasick_Packed_RabinKarp

-- statement from "PROOF/LeangrepProofs/AhoCorasick/Packed/RabinKarp.lean:1128-1129"
section
namespace Leangrep
namespace AhoCorasick
namespace Packed
open RabinKarp
/-- `offsetGroups patterns k`, which groups the needle indices by their byte at offset `k`, equals `groupsOf patterns k` applied to all the needles (a restatement used by the proofs). -/
theorem offsetGroups_eq (patterns : Array ByteArray) (k : Nat) :
    offsetGroups patterns k = groupsOf patterns k patterns.size := sorry
end Packed
end AhoCorasick
end Leangrep
end
