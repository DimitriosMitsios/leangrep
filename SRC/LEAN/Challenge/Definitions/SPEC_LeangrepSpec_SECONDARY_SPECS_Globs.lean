import Challenge.Definitions.CODE_Leangrep_Globset_Glob
import Challenge.Definitions.SPEC_LeangrepSpec_Defs_Globset_Glob

-- copied from "SPEC/LeangrepSpec/SECONDARY_SPECS/Globs.lean:52-58"
section
namespace Leangrep
namespace Globset
/--SECONDARY SPEC
When leangrep treats a glob as a plain literal path, the glob matches a path exactly when the path
is that literal.
-/
def _root_.LeangrepSpec.glob_literal_strategy : Prop :=
  ∀ (g : Glob) (lit : String) (h : g.literal = some lit) (p : ByteArray),
    GlobMatches g p ↔ p = lit.toUTF8
end Globset
end Leangrep
end
