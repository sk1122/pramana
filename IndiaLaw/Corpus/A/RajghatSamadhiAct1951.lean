import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.RajghatSamadhiAct1951
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)"]),
    ("3", ["(1)", "(2)"]),
    ("4", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(2)", "(3)", "(4)", "(5)"]),
    ("5", ["", "(a)", "(b)", "(c)"]),
    ("6", [""]),
    ("7", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(2)"]),
    ("7A", [""]),
    ("8", [""])]


/-- Rajghat Samadhi Act, 1951: every section's subdivision paths. Source: India Code the-rajghat-samadhi-act-1951. -/
def index : ActIndex := {
  id := "rajghat-samadhi-act-1951", title := "Rajghat Samadhi Act, 1951",
  sections := s1}

theorem section_count : index.sections.length = 9 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.RajghatSamadhiAct1951
