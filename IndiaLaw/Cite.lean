import IndiaLaw.Replay1950

/-!
  # Quote the Constitution as it stood on any day

  For every article in `IndiaLaw.Replay1950` (rebuilt back to 1950 from today's official print, its changes replayed
  in the order they came into force), a quotation is a theorem:

      cite advice_1976 : a74 at 19760601 says "aid and advise the President in the exercise of his functions"
      cite no_21A_yet  : a21A at 20000101 absent
      cite heading     : a74 at 19790620 lacks "shall, in the exercise of his functions, act in accordance"

  `says` fails to compile unless the words stand in the article on that day; `lacks` unless they do not; `absent`
  unless the article was not in the Constitution that day. Days are numbers yyyymmdd.
-/
namespace IndiaLaw.Cite
open IndiaLaw.Txt IndiaLaw.History

/-- The words stand somewhere in the article on day `d`. -/
def says (start : Option T) (steps : List Step) (d : Nat) (w : T) : Bool :=
  match asOn start steps d with
  | some (some t) => !(t.occurrences w).isEmpty
  | _ => false

/-- The article is in force on day `d` and the words are nowhere in it. -/
def lacks (start : Option T) (steps : List Step) (d : Nat) (w : T) : Bool :=
  match asOn start steps d with
  | some (some t) => (t.occurrences w).isEmpty
  | _ => false

/-- The article is not in the Constitution on day `d`. -/
def absent (start : Option T) (steps : List Step) (d : Nat) : Bool :=
  asOn start steps d == some none

syntax (name := citeSays) "cite " ident " : " ident " at " num " says " str : command
syntax (name := citeLacks) "cite " ident " : " ident " at " num " lacks " str : command
syntax (name := citeAbsent) "cite " ident " : " ident " at " num " absent" : command

open Lean in
/-- `a74` and `"steps"` name `IndiaLaw.Replay1950.a74_steps`. -/
def art (a : Ident) (part : String) : Ident :=
  mkIdent (Name.mkStr `IndiaLaw.Replay1950 (a.getId.toString ++ "_" ++ part))

macro_rules
  | `(cite $n:ident : $a:ident at $d:num says $w:str) =>
    `(theorem $n : IndiaLaw.Cite.says $(art a "start") $(art a "steps") $d txt!$w = true := by decide +kernel)
  | `(cite $n:ident : $a:ident at $d:num lacks $w:str) =>
    `(theorem $n : IndiaLaw.Cite.lacks $(art a "start") $(art a "steps") $d txt!$w = true := by decide +kernel)
  | `(cite $n:ident : $a:ident at $d:num absent) =>
    `(theorem $n : IndiaLaw.Cite.absent $(art a "start") $(art a "steps") $d = true := by decide +kernel)

/-! Worked examples, each checked by the kernel. -/
cite advice_1976 : a74 at 19760601 says "aid and advise the President in the exercise of his functions"
cite bound_after_1977 : a74 at 19770103 says "act in accordance with such advice"
cite free_before_1977 : a74 at 19770102 lacks "act in accordance with such advice"
cite no_21A_in_2000 : a21A at 20000101 absent
cite education_2010 : a21A at 20100401 says "free and compulsory education to all children of the age of six to fourteen years"

end IndiaLaw.Cite
