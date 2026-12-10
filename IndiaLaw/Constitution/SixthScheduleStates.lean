import IndiaLaw.Constitution.Index

/-! The Sixth Schedule applies to Assam, Meghalaya, Tripura and Mizoram, and some of its text applies only in some
    of them: the official text prints those insertions in footnotes or marks them "in its application to the
    State(s) of ...". `applications` is that data (data/constitution/sixth-schedule-applications.tsv, with the
    footnotes quoted). A reference from a State-specific paragraph to State-specific text resolves only where both
    apply. -/
namespace IndiaLaw.Constitution.SixthScheduleStates
open IndiaLaw.Corpus IndiaLaw.Constitution

/-- Paths of the Sixth Schedule that exist only in some States. -/
def applications : List (String × List String) := [
  ("3A", ["Assam"]),
  ("3B", ["Assam"]),
  ("4(6)", ["Assam"]),
  ("9(3)", ["Tripura", "Mizoram"]),
  ("20BA", ["Assam"]),
  ("20BB", ["Tripura", "Mizoram"])]

def statesOf (p : String) : Option (List String) := (applications.find? (·.1 == p)).map (·.2)

/-- A reference from paragraph `srcPara` of the Sixth Schedule. -/
structure VRef where
  r : Corpus.Ref
  srcPara : String

/-- Every State where the citing paragraph applies also has the cited text. -/
def resolvesWhereItApplies (v : VRef) : Bool :=
  match statesOf v.srcPara, statesOf v.r.dst.path with
  | some s, some t => s.all t.contains
  | _, _ => false

/-- In no State where the citing paragraph applies does the cited text exist. -/
def resolvesNowhere (v : VRef) : Bool :=
  match statesOf v.srcPara, statesOf v.r.dst.path with
  | some s, some t => s.all (fun x => !t.contains x)
  | _, _ => false

def inApplication : List VRef := [
  ⟨⟨⟨"coi-sch", "6", "20BB"⟩, ⟨"coi-sch", "6", "9(3)"⟩, "sub-paragraph (3) of paragraph 9"⟩, "20BB"⟩]

/-- Not in the text that applies everywhere, but present in every State where the citing paragraph applies. -/
theorem in_application_resolve :
    inApplication.all (fun v => !v.r.resolves ix && resolvesWhereItApplies v) = true := by decide +kernel

def dangling : List VRef := [
  ⟨⟨⟨"coi-sch", "6", "20BA"⟩, ⟨"coi-sch", "6", "9(3)"⟩, "sub-paragraph (3) of paragraph 9"⟩, "20BA"⟩]

/-- Cites text that exists in none of the States where the citing paragraph applies. -/
theorem dangling_resolve_nowhere :
    dangling.all (fun v => !v.r.resolves ix && resolvesNowhere v) = true := by decide +kernel

/-- Paragraph 4(5)(iii) lists four amendments to sub-paragraph (4), labelled (a), (b), (c) and, as printed, (a)
    again where (d) is meant ("(a) in clause (e), for the words ..."). -/
theorem para4_5_iii_labels :
    ((schedules.sections.find? (·.1 == "6")).map (fun s => s.2.filter (·.startsWith "4(5)(iii)("))) =
      some ["4(5)(iii)(a)", "4(5)(iii)(b)", "4(5)(iii)(c)", "4(5)(iii)(a)#2"] := by decide +kernel

end IndiaLaw.Constitution.SixthScheduleStates
