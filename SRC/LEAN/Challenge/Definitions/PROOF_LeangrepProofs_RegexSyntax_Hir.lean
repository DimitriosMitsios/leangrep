-- copied from "PROOF/LeangrepProofs/RegexSyntax/Hir.lean:2203-2204"
section
namespace Leangrep
namespace RegexSyntax
namespace Hir
-- (open dropped: names nothing in the Challenge)
-- (open dropped: names nothing in the Challenge)
namespace Dec
-- (open dropped: names nothing in the Challenge)
-- (open dropped: names nothing in the Challenge)
/-- The payload of a leading byte. -/
def lead (n : Nat) : Nat := if n < 0xE0 then n % 32 else if n < 0xF0 then n % 16 else n % 8
end Dec
end Hir
end RegexSyntax
end Leangrep
end
