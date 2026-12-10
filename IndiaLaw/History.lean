import IndiaLaw.Txt

/-!
  # The history of a text, as checked splices

  An article's life is a start (its 1949 words, or nothing if it was added later) and a list of steps, each made by
  a section of an amending Act and in force from a date:

  * `splice pos old new` : "for the words OLD, the words NEW shall be substituted" (`old` and `new` both non-empty),
    "after X, insert NEW" (`old` empty) or "omit OLD" (`new` empty). The kernel refuses the step unless the old words
    really stand at `pos` in the text as it then was.
  * `create text` : a new article inserted; refused if the article already exists.
  * `remove` : the whole article omitted; refused if it does not exist.

  `replay` runs the steps in order and fails (`none`) at the first one that does not fit. `asOn d` keeps only the
  steps in force on day `d` (a number yyyymmdd). Proving `replay start steps = some (some today)` says: the 1949 words,
  changed exactly as the Acts say and in their order, give today's words. If the official print says something else,
  the difference is in the print, not in the law.
-/
namespace IndiaLaw.History
open IndiaLaw.Txt

inductive Op where
  | splice (pos : Nat) (old new : T)
  | create (text : T)
  | remove
  deriving DecidableEq, Repr

/-- One change: which amendment (0 for an order or other instrument, see `by`), which section, in force from. -/
structure Step where
  amendment : Nat
  sec : Nat
  from_ : Nat
  op : Op
  deriving DecidableEq, Repr

/-- Apply one change to an article that may or may not exist. `none` means the change does not fit. -/
def Op.apply : Option T → Op → Option (Option T)
  | some t, .splice p o n => (t.splice p o n).map some
  | none, .create x => some (some x)
  | some _, .remove => some none
  | _, _ => none

def replay (start : Option T) (steps : List Step) : Option (Option T) :=
  steps.foldl (fun acc s => acc.bind (fun a => Op.apply a s.op)) (some start)

/-- The article as it stood on day `d`. -/
def asOn (start : Option T) (steps : List Step) (d : Nat) : Option (Option T) :=
  replay start (steps.filter (·.from_ ≤ d))

/-- The steps are in date order. -/
def ordered (steps : List Step) : Bool :=
  (steps.zip steps.tail).all fun (a, b) => a.from_ ≤ b.from_

/-- The words `w` are in the article on day `d`, somewhere (`pos` is where). -/
def saidOn (start : Option T) (steps : List Step) (d pos : Nat) (w : T) : Bool :=
  match asOn start steps d with
  | some (some t) => t.has pos w
  | _ => false

/-! Small sanity checks of the engine itself. -/
section
def s1 : Step := ⟨44, 37, 19790620, .splice 0 txt!"internal disturbance" txt!"armed rebellion"⟩
example : replay (some txt!"internal disturbance, or") [s1] = some (some txt!"armed rebellion, or") := by decide +kernel
example : replay (some txt!"external aggression, or") [s1] = none := by decide +kernel
example : replay none [⟨1, 1, 19510618, .create txt!"31A."⟩, ⟨44, 1, 19790620, .remove⟩] = some none := by decide +kernel
example : replay (some txt!"x") [⟨1, 1, 19510618, .create txt!"y"⟩] = none := by decide +kernel
example : asOn (some txt!"internal disturbance, or") [s1] 19790619 = some (some txt!"internal disturbance, or") := by
  decide +kernel
end

end IndiaLaw.History
