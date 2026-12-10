import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CentralArmedPoliceForcesGeneralAdministrationAct2026
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(e)(i)", "(1)(f)", "(2)"]),
    ("3", ["(1)", "(1)(a)", "(1)(a)#2", "(2)", "(3)"]),
    ("4", ["(1)", "(1)(a)", "(2)"]),
    ("5", [""]),
    ("6", ["(1)", "(2)"]),
    ("7", [""]),
    ("8", ["(1)", "(2)"])]


/-- Central Armed Police Forces General Administration Act, 2026: every section's subdivision paths. Source: India Code the-central-armed-police-forces-general-administration-act-2026. -/
def index : ActIndex := {
  id := "central-armed-police-forces-general-administration-act-2026", title := "Central Armed Police Forces General Administration Act, 2026",
  sections := s1}

theorem section_count : index.sections.length = 8 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CentralArmedPoliceForcesGeneralAdministrationAct2026
