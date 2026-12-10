-- copied from "CODE/Leangrep/RegexAutomata/Util/Start.lean:21-29"
section
namespace Leangrep
namespace RegexAutomata
namespace Util
namespace Start
-- (open dropped: names nothing in the Challenge)
-- (open dropped: names nothing in the Challenge)
/-- The configuration a search starts in, from the byte before it. -/
inductive Start where
  | nonWordByte
  | wordByte
  | text
  | lineLF
  | lineCR
  | customLineTerminator
  deriving BEq, Repr, Inhabited
end Start
end Util
end RegexAutomata
end Leangrep
end
