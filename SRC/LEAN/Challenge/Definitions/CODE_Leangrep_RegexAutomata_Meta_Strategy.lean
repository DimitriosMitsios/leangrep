import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Api
import Challenge.Definitions.CODE_Leangrep_RegexAutomata_Util_Search
import Challenge.Definitions.CODE_Leangrep_RegexSyntax_Hir

-- copied from "CODE/Leangrep/RegexAutomata/Meta/Strategy.lean:63-68"
section
namespace Leangrep
namespace RegexAutomata
namespace Meta
-- (open dropped: names nothing in the Challenge)
-- (open dropped: names nothing in the Challenge)
-- (open dropped: names nothing in the Challenge)
/-- What `meta::Regex` knows about its patterns besides the compiled engine. -/
structure RegexInfo where
  config : Config
  props : Array RegexSyntax.Hir.Properties
  propsUnion : RegexSyntax.Hir.Properties
  deriving Inhabited
end Meta
end RegexAutomata
end Leangrep
end

-- copied from "CODE/Leangrep/RegexAutomata/Meta/Strategy.lean:300-321"
section
namespace Leangrep
namespace RegexAutomata
namespace Meta
-- (open dropped: names nothing in the Challenge)
-- (open dropped: names nothing in the Challenge)
-- (open dropped: names nothing in the Challenge)
/-- `alternation_literals` (`meta/literal.rs`): the literals of a regex that is a plain
alternation of at least 3,000 of them (one pattern, no look-around, no capture group,
leftmost-first). Below that the lazy DFA is expected to be faster than Aho-Corasick. -/
def alternationLiterals (info : RegexInfo) (hirs : Array RegexSyntax.Hir) :
    Option (Array ByteArray) := do
  guard (hirs.size == 1)
  guard info.props[0]!.lookSet.isEmpty
  guard (info.props[0]!.explicitCapturesLen == 0)
  guard info.props[0]!.isAlternationLiteral
  guard (info.config.matchKind == .leftmostFirst)
  -- One literal isn't worth it.
  let .alternation alts := hirs[0]!.kind | none
  guard (alts.size ≥ 3000)
  let lits ← alts.mapM fun alt =>
    match alt.kind with
    | .literal lit => some lit.bytes
    | .concat exprs => exprs.foldlM (init := ByteArray.empty) fun acc e =>
        match e.kind with
        | .literal lit => some (acc ++ lit.bytes)
        | _ => none
    | _ => none
  return lits
end Meta
end RegexAutomata
end Leangrep
end
