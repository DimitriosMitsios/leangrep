import Challenge.Definitions.CODE_Leangrep_Printer_Color
import Challenge.Definitions.CODE_Leangrep_Termcolor

-- copied from "CODE/Leangrep/Printer/Api.lean:79-111"
section
namespace Leangrep
namespace Printer
open Leangrep.Termcolor
/-- The options of `StandardBuilder`, with Rust's defaults. -/
structure StandardConfig where
  /-- How each part of the output is coloured, if the output takes colour. -/
  colors : ColorSpecs := {}
  stats : Bool := false
  /-- Print the path once above its matches instead of on every line. -/
  heading : Bool := false
  /-- Print the path, when the sink has one. -/
  path : Bool := true
  onlyMatching : Bool := false
  /-- One line per match (`--vimgrep`). -/
  perMatch : Bool := false
  /-- With `perMatch`, print only the first line of a multi-line match. -/
  perMatchOneLine : Bool := false
  /-- Replace each match with this, after capture-group interpolation. -/
  replacement : Option ByteArray := none
  /-- Lines longer than this many bytes are elided. -/
  maxColumns : Option Nat := none
  maxColumnsPreview : Bool := false
  column : Bool := false
  byteOffset : Bool := false
  trimAscii : Bool := false
  /-- Printed between the outputs of two searches. -/
  separatorSearch : Option ByteArray := none
  /-- Printed between groups of context lines that are not contiguous. -/
  separatorContext : Option ByteArray := some "--".toUTF8
  separatorFieldMatch : ByteArray := ":".toUTF8
  separatorFieldContext : ByteArray := "-".toUTF8
  /-- Replaces the path separator in printed paths. -/
  separatorPath : Option UInt8 := none
  /-- Printed after a path instead of the field separator (`-0`). -/
  pathTerminator : Option UInt8 := none
  deriving Inhabited
end Printer
end Leangrep
end
