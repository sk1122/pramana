import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PostOfficeAct2023
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)"]),
    ("3", ["(1)", "(2)", "(2)(a)", "(3)"]),
    ("4", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)"]),
    ("5", ["(1)", "(2)"]),
    ("6", [""]),
    ("7", ["(1)", "(2)"]),
    ("8", [""]),
    ("9", ["(1)", "(2)", "(3)"]),
    ("10", ["(1)", "(2)"]),
    ("11", [""]),
    ("12", [""]),
    ("13", [""]),
    ("14", [""]),
    ("15", ["(1)", "(2)"]),
    ("16", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)"])]


/-- Post Office Act, 2023: every section's subdivision paths. Source: India Code the-post-office-act-2023. -/
def index : ActIndex := {
  id := "post-office-act-2023", title := "Post Office Act, 2023",
  sections := s1}

theorem section_count : index.sections.length = 16 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PostOfficeAct2023
