import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.VicePresidentSPensionAct1997
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["(1)", "(1A)", "(1A)(a)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(3)", "(4)"]),
    ("3", [""]),
    ("3A", ["", "(a)"]),
    ("4", [""]),
    ("5", ["(1)", "(2)"]),
    ("6", ["(1)", "(2)"]),
    ("7", ["(a)", "(b)", "(c)", "(d)", "(e)", "(f)"])]


/-- Vice President S Pension Act, 1997: every section's subdivision paths. Source: India Code the-vice-president-s-pension-act-1997. -/
def index : ActIndex := {
  id := "vice-president-s-pension-act-1997", title := "Vice President S Pension Act, 1997",
  sections := s1}

theorem section_count : index.sections.length = 8 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.VicePresidentSPensionAct1997
