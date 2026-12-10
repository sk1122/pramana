import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.VictoriaMemorialAct1903
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)"]),
    ("2", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(2)", "(3)", "(3A)", "(4)", "(5)", "(6)", "(7)"]),
    ("3", [""]),
    ("4", [""]),
    ("5", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(bb)", "(2)(c)", "(2)(d)", "(2)(da)", "(2)(e)", "(3)"]),
    ("6", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)"])]


/-- Victoria Memorial Act, 1903: every section's subdivision paths. Source: India Code the-victoria-memorial-act-1903. -/
def index : ActIndex := {
  id := "victoria-memorial-act-1903", title := "Victoria Memorial Act, 1903",
  sections := s1}

theorem section_count : index.sections.length = 6 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.VictoriaMemorialAct1903
