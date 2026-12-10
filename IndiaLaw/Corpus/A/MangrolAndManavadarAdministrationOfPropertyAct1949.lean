import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.MangrolAndManavadarAdministrationOfPropertyAct1949
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", ["", "(a)"]),
    ("4", [""]),
    ("5", [""]),
    ("6", ["(1)", "(2)", "(3)"]),
    ("7", [""]),
    ("8", ["(1)", "(2)"]),
    ("9", ["(1)", "(2)"]),
    ("10", ["(1)", "(2)"]),
    ("11", [""]),
    ("12", ["(1)", "(2)", "(1)#2", "(2)#2", "(3)", "(4)", "(5)", "(6)", "(7)"])]


/-- Mangrol and Manavadar Administration of Property Act, 1949: every section's subdivision paths. Source: India Code the-mangrol-and-manavadar-administration-of-property-act-1949. -/
def index : ActIndex := {
  id := "mangrol-and-manavadar-administration-of-property-act-1949", title := "Mangrol and Manavadar Administration of Property Act, 1949",
  sections := s1}

theorem section_count : index.sections.length = 12 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.MangrolAndManavadarAdministrationOfPropertyAct1949
