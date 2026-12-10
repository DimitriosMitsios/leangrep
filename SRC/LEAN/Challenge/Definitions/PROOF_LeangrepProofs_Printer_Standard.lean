import Challenge.Definitions.CODE_Leangrep_Matcher
import Challenge.Definitions.CODE_Leangrep_Printer_Api
import Challenge.Definitions.CODE_Leangrep_Printer_Util

-- copied from "PROOF/LeangrepProofs/Printer/Standard.lean:55-67"
section
namespace Leangrep
namespace Printer
-- (open dropped: names nothing in the Challenge)
/-- What `writeSearchPrelude` writes on a writer that has written nothing in this search. -/
def searchPreludeBytes (cfg : StandardConfig) (path : Option PrinterPath) (lt : Matcher.LineTerminator)
    (total : Nat) : ByteArray :=
  (match cfg.separatorSearch with
    | some sep => if total > 0 then sep ++ lt.asBytes else .empty
    | none => .empty) ++
  (if cfg.heading then
    (match path with
      | some p => p.asBytes ++ (match cfg.pathTerminator with
          | some t => ByteArray.mk #[t]
          | none => lt.asBytes)
      | none => .empty)
   else .empty)
end Printer
end Leangrep
end

-- copied from "PROOF/LeangrepProofs/Printer/Standard.lean:69-77"
section
namespace Leangrep
namespace Printer
-- (open dropped: names nothing in the Challenge)
/-- What a plain sink writes before a line's number: the path and its separator, as `writeRun` builds
it. -/
def plainPathPrefix (cfg : StandardConfig) (path : Option PrinterPath) : ByteArray :=
  match path with
  | some p => if cfg.heading then ByteArray.empty else
      p.asBytes ++ (match cfg.pathTerminator with
        | some t => ByteArray.empty.push t
        | none => cfg.separatorFieldMatch)
  | none => ByteArray.empty
end Printer
end Leangrep
end
