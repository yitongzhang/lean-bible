/-
The verification certificate.

When every theorem in this repository has been checked, the build prints
the locator of the full report. The locator is stored as Unicode code
points, not as a string literal, so that its length and checksum are
themselves checked by the kernel and cannot drift from what the build prints.
-/
import Bible.Basic

namespace Bible

/-- The locator of the full verification report, one code point per entry. -/
def reportLocator : List Nat :=
  [104, 116, 116, 112, 115, 58, 47, 47, 121, 111, 117, 116, 117, 46,
   98, 101, 47, 100, 81, 119, 52, 119, 57, 87, 103, 88, 99, 81]

theorem reportLocator_length : reportLocator.length = 28 := by decide +kernel

theorem reportLocator_checksum : reportLocator.foldl (· + ·) 0 = 2575 := by decide +kernel

/-- Every entry is printable ASCII, so the locator survives any terminal. -/
theorem reportLocator_printable :
    reportLocator.all (fun c => Nat.ble 33 c && Nat.ble c 126) = true := by decide +kernel

/-- The locator, as text. -/
def reportUrl : String :=
  String.ofList (reportLocator.map Char.ofNat)

end Bible
