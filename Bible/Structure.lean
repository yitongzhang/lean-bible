/-
Layer 1. The shape of the canon: books, chapters, verses.
The data is `Bible.canon`, generated from the King James text.
-/
import Bible.Basic
import Bible.Canon

namespace Bible

/-- Chapters in a list of books. -/
def chapterCount (books : List (List Nat)) : Nat :=
  books.foldl (fun acc b => acc + b.length) 0

/-- Verses in a list of books. -/
def verseCount (books : List (List Nat)) : Nat :=
  books.foldl (fun acc b => b.foldl (· + ·) acc) 0

theorem canon_books : canon.length = 66 := by decide +kernel

theorem canon_book_names : bookNames.length = canon.length := by decide +kernel

theorem canon_chapters : chapterCount canon = 1189 := by decide +kernel

theorem canon_verses : verseCount canon = 31102 := by decide +kernel

theorem old_testament_chapters :
    chapterCount (canon.take oldTestamentBooks) = 929 := by decide +kernel

theorem new_testament_chapters :
    chapterCount (canon.drop oldTestamentBooks) = 260 := by decide +kernel

theorem old_testament_verses :
    verseCount (canon.take oldTestamentBooks) = 23145 := by decide +kernel

theorem new_testament_verses :
    verseCount (canon.drop oldTestamentBooks) = 7957 := by decide +kernel

/-- Psalms is book 19. Psalm 119 is the longest chapter in the canon. -/
theorem psalm_119_is_longest :
    versesIn canon 19 119 = 176 ∧
    canon.all (fun b => b.all (fun v => Nat.ble v 176)) = true := by decide +kernel

/-- Psalm 117 is the shortest chapter in the canon. -/
theorem psalm_117_is_shortest :
    versesIn canon 19 117 = 2 ∧
    canon.all (fun b => b.all (fun v => Nat.ble 2 v)) = true := by decide +kernel

/-- No chapter is empty, and no book is. -/
theorem canon_has_no_empty_chapter :
    canon.all (fun b => !b.isEmpty && b.all (fun v => Nat.ble 1 v)) = true := by decide +kernel

/-- The first and last verses of the canon resolve; the verse after the last does not. -/
theorem canon_ends :
    resolves canon 1001001 = true ∧
    resolves canon 66022021 = true ∧
    resolves canon 66022022 = false := by decide +kernel

end Bible
