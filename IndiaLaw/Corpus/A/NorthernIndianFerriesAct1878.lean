import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.NorthernIndianFerriesAct1878
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", [""]),
    ("4", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("5", [""]),
    ("6", [""]),
    ("7", [""]),
    ("7A", [""]),
    ("8", [""]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(e)", "(1)(f)", "(2)"]),
    ("13", [""]),
    ("14", [""]),
    ("15", [""]),
    ("16", [""]),
    ("17", [""]),
    ("18", [""]),
    ("19", [""]),
    ("20", [""]),
    ("21", [""]),
    ("22", [""]),
    ("23", [""]),
    ("24", [""]),
    ("25", [""]),
    ("26", [""]),
    ("27", [""]),
    ("28", [""]),
    ("29", [""]),
    ("30", [""]),
    ("31", [""]),
    ("32", [""]),
    ("33", [""]),
    ("34", [""]),
    ("35", [""]),
    ("36", [""])]


/-- Northern Indian Ferries Act, 1878: every section's subdivision paths. Source: India Code the-northern-indian-ferries-act-1878. -/
def index : ActIndex := {
  id := "northern-indian-ferries-act-1878", title := "Northern Indian Ferries Act, 1878",
  sections := s1}

theorem section_count : index.sections.length = 37 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.NorthernIndianFerriesAct1878
