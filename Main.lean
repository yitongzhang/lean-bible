import Bible

/-! `lake exe verify` prints the results the theorems prove, read from the same data. -/

open Bible

def pad (s : String) (n : Nat) : String :=
  s ++ String.ofList (List.replicate (n - s.length) ' ')

def tallyLine (t : Tally) : String :=
  let verdict := if t.sum == t.stated.value then "balances" else "DOES NOT BALANCE"
  s!"  {pad t.name 18} listed {pad (toString t.sum) 8} stated {pad (toString t.stated.value) 8} {verdict}"

def parallelLine (p : Parallel) : String :=
  let verdict := if p.first.value == p.second.value then "agree" else "DISAGREE"
  s!"  {pad p.what 50} {pad p.first.ref 18} {pad (toString p.first.value) 8} " ++
  s!"{pad p.second.ref 20} {pad (toString p.second.value) 8} {verdict}"

def main : IO Unit := do
  IO.println "Lean Bible"
  IO.println ""
  IO.println s!"Canon: {canon.length} books, {chapterCount canon} chapters, {verseCount canon} verses"
  IO.println ""
  IO.println "Tallies"
  for t in tallies do IO.println (tallyLine t)
  IO.println ""
  IO.println "Genesis 5"
  IO.println s!"  Methuselah dies in year {nthD 0 (deathYears 0 genesis5) 7}; the flood is year {floodYear}"
  IO.println ""
  IO.println "Matthew 1"
  IO.println s!"  names in the line: {matthew1.length}; generations claimed: {matthew1Claim.foldl (· + ·) 0}"
  IO.println ""
  IO.println "Parallel passages"
  for p in parallels do IO.println (parallelLine p)
  IO.println ""
  IO.println "Cross-references are checked at build time: see Gen/Summary.lean."
  IO.println ""
  IO.println s!"Full report: {reportUrl}"
