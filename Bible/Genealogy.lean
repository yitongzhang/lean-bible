/-
Layer 3, unit C. Matthew 1.

Verses 2 to 16 give a line of names from Abraham to Jesus. Verse 17 says
the line is three spans of fourteen generations. `matthew1` holds the
names, parsed from the "begat" chain, each with the verse it comes from.
-/
import Bible.Basic
import Bible.Figures

namespace Bible

/-- The line has 41 names. -/
theorem matthew1_names : matthew1.length = 41 := by decide +kernel

/-- Verse 17 claims fourteen, fourteen and fourteen. -/
theorem matthew1_claim : matthew1Claim = [14, 14, 14] := by decide +kernel

/-- Three spans of fourteen need 42 names. The line has one fewer. -/
theorem matthew1_one_short :
    matthew1.length + 1 = matthew1Claim.foldl (· + ·) 0 := by decide +kernel

/-- The line cannot be cut into three spans of fourteen that share no name.
    This holds for every possible cut, not just the obvious one. -/
theorem matthew1_no_partition (a b c : List (String × String))
    (ha : a.length = 14) (hb : b.length = 14) (hc : c.length = 14) :
    a ++ b ++ c ≠ matthew1 := by
  intro h
  have hlen := congrArg List.length h
  rw [List.length_append, List.length_append, ha, hb, hc, matthew1_names] at hlen
  exact absurd hlen (by decide)

/-- The spans as the text cuts them: Abraham to David, David to the carrying
    away (Jechonias), the carrying away to Christ. David is name 14 and
    Jechonias is name 28. Counting each name once gives 14, 14, 13. -/
theorem matthew1_spans_counting_once :
    [(matthew1.take 14).length,
     ((matthew1.drop 14).take 14).length,
     (matthew1.drop 28).length] = [14, 14, 13] := by decide +kernel

/-- Counting both ends of every span, so that David and Jechonias are each
    counted twice, gives 14, 15, 14. -/
theorem matthew1_spans_counting_both_ends :
    [(matthew1.take 14).length,
     ((matthew1.drop 13).take 15).length,
     (matthew1.drop 27).length] = [14, 15, 14] := by decide +kernel

end Bible
