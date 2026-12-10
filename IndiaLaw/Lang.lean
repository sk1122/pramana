import IndiaLaw.Constitution.Text

/-!
  # Write a Bill, and see what it changes

  A Bill is a list of clauses, each on one article of today's official text (`IndiaLaw.Constitution.Text`):

      bill Sixteen "Votes at sixteen" where
        in a326 replace "eighteen years" with "sixteen years"

  * `replace "A" with "B"` : the words A must stand exactly once in the article
  * `strike "A"`           : the same, and A is taken out
  * `after "A" insert "B"` : B goes right after A, which must stand exactly once
  * `substitute "…"`       : the whole article is replaced

  `bill` defines the Bill and proves that every clause applies; if the words are not there, or are there twice, the
  file does not compile. `#test Sixteen` lists which of the tests in `IndiaLaw.Charter` the Bill would break, and
  `breaks Sixteen [ids]` states it as a theorem.
-/
namespace IndiaLaw.Lang
open IndiaLaw.Txt

inductive Edit where
  | replace (old new : T)
  | strike (old : T)
  | insertAfter (anchor new : T)
  | substitute (text : T)

/-- The one place `w` stands in `t`, if it stands exactly once. -/
def once (t w : T) : Option Nat :=
  match t.occurrences w with
  | [p] => some p
  | _ => none

def Edit.apply (t : T) : Edit → Option T
  | .replace o n => (once t o).bind fun p => t.splice p o n
  | .strike o => (once t o).bind fun p => t.splice p o T.empty
  | .insertAfter a n => (once t a).bind fun p => t.splice (p + a.len) T.empty n
  | .substitute x => some x

structure Clause where
  art : String
  base : T
  edit : Edit

structure Bill where
  title : String
  clauses : List Clause

/-- The article after every clause of the Bill on it, in order; `none` if one does not apply. -/
def Bill.result (b : Bill) (art : String) (base : T) : Option T :=
  b.clauses.foldl (fun acc c => if c.art == art then acc.bind (Edit.apply · c.edit) else acc) (some base)

def Bill.touches (b : Bill) (art : String) : Bool := b.clauses.any (·.art == art)

def Bill.applies (b : Bill) : Bool := b.clauses.all fun c => (b.result c.art c.base).isSome

/-- A test of the Constitution: words that stand in an article today (at `pos`), and what they mean. -/
structure Test where
  id : String
  art : String
  base : T
  pos : Nat
  words : T
  means : String

def Test.today (t : Test) : Bool := t.base.has t.pos t.words

/-- Does the test still hold once the Bill is law? Articles the Bill does not touch keep today's words. -/
def Bill.keeps (b : Bill) (t : Test) : Bool :=
  if b.touches t.art then
    match b.result t.art t.base with
    | some x => !(x.occurrences t.words).isEmpty
    | none => false
  else t.today

def Bill.broken (b : Bill) (ts : List Test) : List String := (ts.filter (!b.keeps ·)).map (·.id)

declare_syntax_cat billClause
syntax "in " ident " replace " str " with " str : billClause
syntax "in " ident " strike " str : billClause
syntax "in " ident " after " str " insert " str : billClause
syntax "in " ident " substitute " str : billClause
syntax (name := billCmd) "bill " ident str " where" (ppLine billClause)+ : command

open Lean in
def artName (a : Ident) : String := (a.getId.toString.drop 1).toString

open Lean in
def artRef (a : Ident) : Ident := mkIdent (Name.mkStr `IndiaLaw.Constitution.Text a.getId.toString)

open Lean Elab Command in
def clauseTerm (c : TSyntax `billClause) : MacroM (TSyntax `term) := do
  match c with
  | `(billClause| in $a:ident replace $o:str with $n:str) =>
    `(⟨$(quote (artName a)), $(artRef a), .replace txt!$o txt!$n⟩)
  | `(billClause| in $a:ident strike $o:str) =>
    `(⟨$(quote (artName a)), $(artRef a), .strike txt!$o⟩)
  | `(billClause| in $a:ident after $o:str insert $n:str) =>
    `(⟨$(quote (artName a)), $(artRef a), .insertAfter txt!$o txt!$n⟩)
  | `(billClause| in $a:ident substitute $x:str) =>
    `(⟨$(quote (artName a)), $(artRef a), .substitute txt!$x⟩)
  | _ => Macro.throwUnsupported

open Lean in
macro_rules
  | `(bill $n:ident $t:str where $cs:billClause*) => do
    let terms ← cs.mapM clauseTerm
    let ok := mkIdent (n.getId.appendAfter "_applies")
    `(def $n : IndiaLaw.Lang.Bill := ⟨$t, [$terms,*]⟩
      theorem $ok : IndiaLaw.Lang.Bill.applies $n = true := by decide +kernel)

end IndiaLaw.Lang
