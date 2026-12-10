import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ManoeuvresFieldFiringAndArtilleryPracticeAct1938
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)", "(2)", "(3)"]),
    ("3", ["(1)", "(1)(a)", "(2)"]),
    ("4", [""]),
    ("5", [""]),
    ("6", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)"]),
    ("7", ["", "(a)"]),
    ("8", ["", "(a)", "(b)"]),
    ("9", ["(1)", "(2)", "(3)", "(4)"]),
    ("10", ["(1)", "(1)(a)", "(2)"]),
    ("11", [""]),
    ("12", ["", "(a)"]),
    ("13", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)"])]


/-- Manoeuvres Field Firing and Artillery Practice Act, 1938: every section's subdivision paths. Source: India Code the-manoeuvres-field-firing-and-artillery-practice-act-1938. -/
def index : ActIndex := {
  id := "manoeuvres-field-firing-and-artillery-practice-act-1938", title := "Manoeuvres Field Firing and Artillery Practice Act, 1938",
  sections := s1}

theorem section_count : index.sections.length = 13 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ManoeuvresFieldFiringAndArtilleryPracticeAct1938
