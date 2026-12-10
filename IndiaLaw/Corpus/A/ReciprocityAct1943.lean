import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ReciprocityAct1943
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(3)"]),
    ("2", [""]),
    ("3", [""]),
    ("4", [""]),
    ("5", [""]),
    ("6", [""]),
    ("7", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(3)"]),
    ("8", [""])]


/-- Reciprocity Act, 1943: every section's subdivision paths. Source: India Code the-reciprocity-act-1943. -/
def index : ActIndex := {
  id := "reciprocity-act-1943", title := "Reciprocity Act, 1943",
  sections := s1}

theorem section_count : index.sections.length = 8 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["1"] := by decide +kernel

end IndiaLaw.Corpus.A.ReciprocityAct1943
