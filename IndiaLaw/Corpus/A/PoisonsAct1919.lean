import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PoisonsAct1919
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)"]),
    ("3", [""]),
    ("5", [""]),
    ("6", ["(1)", "(2)"]),
    ("7", [""]),
    ("8", ["(1)", "(1)(a)", "(1)(a)(i)", "(2)"]),
    ("9", ["(1)", "(2)", "(1)#2", "(2)#2", "(3)", "(4)", "(5)", "(1)#3", "(2)#3", "(3)#2", "(3)(a)"])]


/-- Poisons Act, 1919: every section's subdivision paths. Source: India Code the-poisons-act-1919. -/
def index : ActIndex := {
  id := "poisons-act-1919", title := "Poisons Act, 1919",
  sections := s1}

theorem section_count : index.sections.length = 8 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PoisonsAct1919
