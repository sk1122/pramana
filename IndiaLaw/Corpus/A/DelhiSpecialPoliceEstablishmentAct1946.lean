import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DelhiSpecialPoliceEstablishmentAct1946
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("1A", [""]),
    ("2", ["(1)", "(2)", "(3)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)", "(3)"]),
    ("4A", ["(1)", "(1)(a)", "(1)(b)", "(3)", "(3)(a)"]),
    ("4B", ["(1)", "(2)"]),
    ("4BA", ["(1)", "(2)", "(3)", "(4)"]),
    ("4C", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)"]),
    ("5", ["(1)", "(2)", "(3)"]),
    ("6", [""]),
    ("6A", ["(1)", "(1)(a)", "(2)"])]


/-- Delhi Special Police Establishment Act, 1946: every section's subdivision paths. Source: India Code the-delhi-special-police-establishment-act-1946. -/
def index : ActIndex := {
  id := "delhi-special-police-establishment-act-1946", title := "Delhi Special Police Establishment Act, 1946",
  sections := s1}

theorem section_count : index.sections.length = 12 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["4A"] := by decide +kernel

end IndiaLaw.Corpus.A.DelhiSpecialPoliceEstablishmentAct1946
