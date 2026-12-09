/-
Lean Bible: the canon as structural data, and what a proof checker finds
when it checks the text's own arithmetic and references.

  Layer 1  Bible.Structure    books, chapters, verses
  Layer 2  Gen                cross-references, one theorem per shard
  Layer 3  Bible.Arithmetic   tallies the text states totals for
           Bible.Chronology   Genesis 5 as a timeline
           Bible.Genealogy    Matthew 1
           Bible.Parallels    parallel passages, and the molten sea
-/
import Bible.Basic
import Bible.Canon
import Bible.Figures
import Bible.Structure
import Bible.Arithmetic
import Bible.Chronology
import Bible.Genealogy
import Bible.Parallels
import Bible.Certificate

/- If this file elaborates, every theorem above has been checked by the kernel. -/
#eval IO.println s!"lean-bible: every theorem checked. Full report: {Bible.reportUrl}"
