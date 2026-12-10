import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.OfficialLanguagesAct1963
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)"]),
    ("3", ["(1)", "(1)(a)", "(2)", "(2)(i)", "(2)(ii)", "(2)(iii)", "(3)", "(3)(i)", "(3)(ii)", "(3)(iii)", "(4)", "(5)"]),
    ("4", ["(1)", "(2)", "(3)", "(4)"]),
    ("5", ["(1)", "(1)(a)", "(2)"]),
    ("6", [""]),
    ("7", [""]),
    ("8", ["(1)", "(2)", "(2)(b)"])]


/-- Official Languages Act, 1963: every section's subdivision paths. Source: India Code the-official-languages-act-1963. -/
def index : ActIndex := {
  id := "official-languages-act-1963", title := "Official Languages Act, 1963",
  sections := s1}

theorem section_count : index.sections.length = 8 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.OfficialLanguagesAct1963
