import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.GoaDamanAndDiuAdministrationAct1962
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)"]),
    ("3", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(b)(i)", "(2)(b)(ii)", "(3)"]),
    ("4", [""]),
    ("5", ["(1)", "(2)"]),
    ("6", [""]),
    ("8", [""]),
    ("9", ["(1)", "(2)"]),
    ("10", ["(1)", "(2)"]),
    ("11", ["(1)", "(2)"])]


/-- Goa Daman and Diu Administration Act, 1962: every section's subdivision paths. Source: India Code the-goa-daman-and-diu-administration-act-1962. -/
def index : ActIndex := {
  id := "goa-daman-and-diu-administration-act-1962", title := "Goa Daman and Diu Administration Act, 1962",
  sections := s1}

theorem section_count : index.sections.length = 10 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.GoaDamanAndDiuAdministrationAct1962
