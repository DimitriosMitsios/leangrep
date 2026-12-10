import Challenge.Definitions.CODE_Leangrep_Termcolor

-- copied from "CODE/Leangrep/Printer/Color.lean:59-68"
section
namespace Leangrep
namespace Printer
open Leangrep.Termcolor (Color ColorSpec )
/-- A merged set of colour specifications, one for each part of the output that the printers
colour. The default has no colours. -/
structure ColorSpecs where
  path : ColorSpec := {}
  line : ColorSpec := {}
  column : ColorSpec := {}
  matched : ColorSpec := {}
  /-- For a whole line that has a match. -/
  highlight : ColorSpec := {}
  deriving Repr, Inhabited
end Printer
end Leangrep
end
