import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CentralReservePoliceForceAct1949
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)"]),
    ("3", ["(1)", "(2)"]),
    ("4", ["(1)", "(2)"]),
    ("5", [""]),
    ("6", ["", "(a)"]),
    ("7", ["(1)", "(2)"]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", ["", "(a)", "(e)"]),
    ("10", ["", "(a)", "(p)"]),
    ("11", ["(1)", "(1)(a)", "(1)(c)", "(1)(d)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(4)"]),
    ("12", ["(1)", "(2)"]),
    ("13", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("14", [""]),
    ("15", ["(1)", "(2)"]),
    ("16", ["(1)", "(2)", "(2)(i)"]),
    ("17", ["(1)", "(2)", "(3)"]),
    ("18", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(3)"]),
    ("19", [""])]


/-- Central Reserve Police Force Act, 1949: every section's subdivision paths. Source: India Code the-central-reserve-police-force-act-1949. -/
def index : ActIndex := {
  id := "central-reserve-police-force-act-1949", title := "Central Reserve Police Force Act, 1949",
  sections := s1}

theorem section_count : index.sections.length = 19 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CentralReservePoliceForceAct1949
