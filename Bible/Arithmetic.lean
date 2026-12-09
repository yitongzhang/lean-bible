/-
Layer 3, unit A. Tallies: places where the text lists figures and then
states their total. Each theorem says what the listed figures add up to,
what the text says they add up to, and whether the two agree.

The figures are in `Bible/Figures.lean`, each beside the verse it was read from.
-/
import Bible.Basic
import Bible.Figures

namespace Bible

/-! ## Ezra 2 -/

theorem ezra2_listed : ezra2.sum = 29818 := by decide +kernel

theorem ezra2_stated : ezra2.stated.value = 42360 := by decide +kernel

/-- The families listed in Ezra 2 do not add up to the total in Ezra 2:64. -/
theorem ezra2_does_not_balance : ¬ ezra2.Balances := by decide +kernel

/-- The stated total exceeds the listed figures by 12,542. -/
theorem ezra2_shortfall : ezra2.stated.value - ezra2.sum = 12542 := by decide +kernel

/-! ## Nehemiah 7 -/

theorem nehemiah7_listed : nehemiah7.sum = 31089 := by decide +kernel

theorem nehemiah7_stated : nehemiah7.stated.value = 42360 := by decide +kernel

/-- The families listed in Nehemiah 7 do not add up to the total in Nehemiah 7:66. -/
theorem nehemiah7_does_not_balance : ¬ nehemiah7.Balances := by decide +kernel

/-- The stated total exceeds the listed figures by 11,271. -/
theorem nehemiah7_shortfall : nehemiah7.stated.value - nehemiah7.sum = 11271 := by decide +kernel

/-- The two copies of the register state the same total and list different sums. -/
theorem ezra2_nehemiah7 :
    ezra2.stated.value = nehemiah7.stated.value ∧
    nehemiah7.sum - ezra2.sum = 1271 := by decide +kernel

/-! ## Numbers 1, 2 and 26: the censuses -/

/-- The twelve tribes of the first census add up to the total in Numbers 1:46. -/
theorem numbers1_balances : numbers1.Balances := by decide +kernel

theorem numbers1_total : numbers1.sum = 603550 := by decide +kernel

theorem numbers2Judah_balances : numbers2Judah.Balances := by decide +kernel

theorem numbers2Reuben_balances : numbers2Reuben.Balances := by decide +kernel

theorem numbers2Ephraim_balances : numbers2Ephraim.Balances := by decide +kernel

theorem numbers2Dan_balances : numbers2Dan.Balances := by decide +kernel

/-- The four camps add up to the total in Numbers 2:32. -/
theorem numbers2_balances : numbers2.Balances := by decide +kernel

/-- Numbers 1 and Numbers 2 count the same people two ways and reach the same total. -/
theorem numbers1_numbers2 : numbers1.sum = numbers2.sum := by decide +kernel

/-- The twelve tribes of the second census add up to the total in Numbers 26:51. -/
theorem numbers26_balances : numbers26.Balances := by decide +kernel

theorem numbers26_total : numbers26.sum = 601730 := by decide +kernel

/-- Between the two censuses the count fell by 1,820. -/
theorem census_decline : numbers1.sum - numbers26.sum = 1820 := by decide +kernel

/-! ## Numbers 3: the Levites -/

theorem numbers3_listed : numbers3.sum = 22300 := by decide +kernel

theorem numbers3_stated : numbers3.stated.value = 22000 := by decide +kernel

/-- The three Levite families do not add up to the total in Numbers 3:39. -/
theorem numbers3_does_not_balance : ¬ numbers3.Balances := by decide +kernel

/-- Here the listed figures exceed the stated total, by 300. -/
theorem numbers3_excess : numbers3.sum - numbers3.stated.value = 300 := by decide +kernel

/-! ## The exact fault list -/

/-- Every tally checked, in the order of the canon. -/
def tallies : List Tally :=
  [numbers1, numbers2Judah, numbers2Reuben, numbers2Ephraim, numbers2Dan, numbers2,
   numbers3, numbers26, ezra2, nehemiah7]

/-- Of the ten tallies, exactly three do not balance: Numbers 3, Ezra 2, Nehemiah 7. -/
theorem tally_faults :
    tallies.map (fun t => decide t.Balances) =
      [true, true, true, true, true, true, false, true, false, false] := by decide +kernel

end Bible
