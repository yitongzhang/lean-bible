/-
Layer 3, unit D. Parallel passages: the same quantity, reported in two books.
Unit E. The molten sea of 1 Kings 7:23.
-/
import Bible.Basic
import Bible.Figures

namespace Bible

/-- The two figures for each parallel, in order. -/
theorem parallels_values :
    parallels.map (fun p => (p.first.value, p.second.value)) =
      [(800000, 1100000), (500000, 470000), (22, 42), (18, 8), (40000, 4000),
       (700, 7000), (700, 7000), (2000, 3000), (42360, 42360)] := by decide +kernel

/-- Of the nine parallels, the first eight disagree and the last agrees. -/
theorem parallels_faults :
    parallels.map (fun p => decide (p.first.value = p.second.value)) =
      [false, false, false, false, false, false, false, false, true] := by decide +kernel

/-- Three of the eight differ by a factor of exactly ten. -/
theorem parallels_tenfold :
    (parallels.filter (fun p =>
      p.first.value == 10 * p.second.value || p.second.value == 10 * p.first.value)).length = 3 := by
  decide +kernel

/-! ## The molten sea -/

/-- Thirty cubits around, ten across: a ratio of exactly three. -/
theorem sea_ratio : seaCircumference.value = 3 * seaDiameter.value := by decide +kernel

/-- Archimedes' lower bound is π > 223/71. It is assumed here, not proved.
    Under it, a circle ten cubits across is more than thirty cubits around:
    `71 * circumference < 223 * diameter`. -/
theorem sea_below_archimedes :
    71 * seaCircumference.value < 223 * seaDiameter.value := by decide +kernel

end Bible
