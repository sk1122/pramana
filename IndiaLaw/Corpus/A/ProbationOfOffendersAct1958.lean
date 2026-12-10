import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ProbationOfOffendersAct1958
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("5", ["(1)", "(1)(a)", "(2)", "(3)"]),
    ("6", ["(1)", "(2)"]),
    ("7", [""]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", ["(1)", "(2)", "(3)", "(3)(a)", "(4)"]),
    ("10", [""]),
    ("11", ["(1)", "(2)", "(3)", "(4)"]),
    ("12", [""]),
    ("13", ["(1)", "(1)(a)", "(2)", "(3)"]),
    ("14", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("15", [""]),
    ("16", [""]),
    ("17", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(3)"]),
    ("18", [""]),
    ("19", [""])]


/-- Probation of Offenders Act, 1958: every section's subdivision paths. Source: India Code the-probation-of-offenders-act-1958. -/
def index : ActIndex := {
  id := "probation-of-offenders-act-1958", title := "Probation of Offenders Act, 1958",
  sections := s1}

theorem section_count : index.sections.length = 19 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ProbationOfOffendersAct1958
