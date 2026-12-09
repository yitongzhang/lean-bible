/-
The vocabulary every other file uses. Nothing here is specific to one passage.
-/
namespace Bible

/-- One number, read from one verse. The verse text travels with the value
    so a reader can check the reading without leaving the file. -/
structure Figure where
  ref : String
  value : Nat
  text : String

/-- A tally: figures the text lists, and the total the text itself states for them. -/
structure Tally where
  name : String
  parts : List Figure
  stated : Figure

/-- The sum of the listed figures. -/
def Tally.sum (t : Tally) : Nat :=
  t.parts.foldl (fun acc f => acc + f.value) 0

/-- A tally balances when its listed figures add up to its stated total. -/
def Tally.Balances (t : Tally) : Prop :=
  t.sum = t.stated.value

instance (t : Tally) : Decidable t.Balances :=
  inferInstanceAs (Decidable (t.sum = t.stated.value))

/-- One generation of Genesis 5. -/
structure Patriarch where
  name : String
  /-- Age at the birth of the next in line. -/
  begat : Figure
  /-- Years lived after that birth. -/
  after : Figure
  /-- Total years, as the text states them. -/
  lifespan : Figure

/-- One quantity reported in two books. -/
structure Parallel where
  what : String
  first : Figure
  second : Figure

/-! ## References

A verse is a number `BBCCCVVV`: book, chapter, verse. Genesis 1:1 is
`1001001`, Revelation 22:21 is `66022021`. A cross-reference is three of
them side by side: the source verse, then the first and last verse of the
target. A single-verse target repeats itself.
-/

/-- Zero-based lookup with a default. Structural, so the kernel can run it. -/
def nthD {α : Type} (d : α) : List α → Nat → α
  | [], _ => d
  | x :: _, 0 => x
  | _ :: xs, n + 1 => nthD d xs n

/-- Verses in a chapter, or 0 when the book or chapter does not exist. -/
def versesIn (canon : List (List Nat)) (book chapter : Nat) : Nat :=
  if book = 0 ∨ chapter = 0 then 0
  else nthD 0 (nthD [] canon (book - 1)) (chapter - 1)

/-- A verse resolves when its book, chapter and verse all exist in the canon. -/
def resolves (canon : List (List Nat)) (r : Nat) : Bool :=
  let verse := r % 1000
  Nat.ble 1 verse && Nat.ble verse (versesIn canon (r / 1000000) (r / 1000 % 1000))

/-- A cross-reference is sound when all three of its verses resolve and the
    target range does not run backwards. -/
def sound (canon : List (List Nat)) (x : Nat) : Bool :=
  let source := x / 10000000000000000
  let first := x / 100000000 % 100000000
  let last := x % 100000000
  resolves canon source && resolves canon first && resolves canon last && Nat.ble first last

/-- The cross-references in a list that are not sound, in order. -/
def faults (canon : List (List Nat)) (xs : List Nat) : List Nat :=
  xs.filter (fun x => !sound canon x)

end Bible
