import Challenge.Definitions.CODE_Leangrep_Searcher_Lines
import Challenge.Definitions.SPEC_LeangrepSpec_Defs_Searcher_Lines

-- statement from "PROOF/LeangrepProofs/Searcher/Lines.lean:32-69"
section
namespace Leangrep
namespace Searcher
-- (open dropped: names nothing in the Challenge)
/-- Stepping through the lines of a byte range (ending within the text, text size within the address range) returns nothing exactly when the range is used up; otherwise it returns the non-empty line starting at the current position, ending after the next line terminator or at the range end, and moves the position to the line's end. -/
theorem LineStep.next_spec (st : LineStep) (bytes : ByteArray) (h : st.end ≤ bytes.size)
    (hsz : bytes.size < USize.size) :
    (st.next bytes = none ↔ st.end ≤ st.pos) ∧
    (∀ s e st', st.next bytes = some ((s, e), st') →
      s = st.pos ∧ IsLine st.lineTerm bytes st.end s e ∧ st' = { st with pos := e }) := sorry
end Searcher
end Leangrep
end
