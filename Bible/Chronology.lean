/-
Layer 3, unit B. Genesis 5 as a timeline.

Years are counted from the creation of Adam, year 0. A patriarch's birth
year is the sum of the ages at which each of his ancestors begat the next.
-/
import Bible.Basic
import Bible.Figures

namespace Bible

/-- For every patriarch, age at the heir's birth plus years after equals the lifespan stated. -/
theorem genesis5_lifespans_consistent :
    genesis5.all (fun p => p.begat.value + p.after.value == p.lifespan.value) = true := by
  decide +kernel

/-- Birth years, Adam first, given the year the first of the list was born. -/
def birthYears : Nat → List Patriarch → List Nat
  | _, [] => []
  | year, p :: rest => year :: birthYears (year + p.begat.value) rest

/-- Death years: birth year plus lifespan. -/
def deathYears : Nat → List Patriarch → List Nat
  | _, [] => []
  | year, p :: rest => (year + p.lifespan.value) :: deathYears (year + p.begat.value) rest

/-- The year Noah was born: the sum of all nine ages in Genesis 5. -/
def noahBirthYear : Nat :=
  genesis5.foldl (fun acc p => acc + p.begat.value) 0

/-- The year of the flood. -/
def floodYear : Nat :=
  noahBirthYear + noahAtFlood.value

theorem genesis5_births :
    birthYears 0 genesis5 = [0, 130, 235, 325, 395, 460, 622, 687, 874] := by decide +kernel

theorem genesis5_deaths :
    deathYears 0 genesis5 = [930, 1042, 1140, 1235, 1290, 1422, 987, 1656, 1651] := by
  decide +kernel

theorem noah_born : noahBirthYear = 1056 := by decide +kernel

theorem flood_year : floodYear = 1656 := by decide +kernel

/-- Methuselah, eighth in the list, dies in the year of the flood. -/
theorem methuselah_dies_in_the_year_of_the_flood :
    nthD 0 (deathYears 0 genesis5) 7 = floodYear := by decide +kernel

/-- No patriarch of Genesis 5 is recorded alive after the year of the flood. -/
theorem none_outlive_the_flood :
    (deathYears 0 genesis5).all (fun y => Nat.ble y floodYear) = true := by decide +kernel

/-- Noah's own figures agree: 600 at the flood, 350 after, 950 in all. -/
theorem noah_lifespan_consistent :
    noahAtFlood.value + noahAfterFlood.value = noahLifespan.value := by decide +kernel

end Bible
