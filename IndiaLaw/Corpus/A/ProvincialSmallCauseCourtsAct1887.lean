import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ProvincialSmallCauseCourtsAct1887
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["", "(a)"]),
    ("4", [""]),
    ("5", ["(1)", "(2)"]),
    ("6", [""]),
    ("7", ["(1)", "(2)"]),
    ("8", ["(1)", "(2)", "(3)", "(4)"]),
    ("9", [""]),
    ("10", [""]),
    ("11", ["(1)", "(2)", "(3)"]),
    ("12", ["(1)", "(2)", "(3)", "(4)"]),
    ("13", [""]),
    ("14", ["(1)", "(2)"]),
    ("15", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(a)#2", "(3)(b)", "(3)#2"]),
    ("16", [""]),
    ("17", ["(1)", "(2)"]),
    ("18", ["(1)", "(2)"]),
    ("19", ["(1)", "(2)"]),
    ("20", ["(1)", "(2)"]),
    ("21", ["(1)", "(2)", "(3)"]),
    ("22", [""]),
    ("23", ["(1)", "(2)"]),
    ("24", [""]),
    ("25", [""]),
    ("26", [""]),
    ("27", [""]),
    ("28", ["(1)", "(1)(a)", "(2)"]),
    ("29", [""]),
    ("30", [""]),
    ("31", ["(1)", "(2)"]),
    ("32", ["(1)", "(1)(a)", "(2)"]),
    ("33", [""]),
    ("34", ["", "(a)"]),
    ("35", ["(1)", "(2)"]),
    ("36", [""]),
    ("37", ["", "(a)", "(b)", "(a)#2", "(b)#2", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)"])]


/-- Provincial Small Cause Courts Act, 1887: every section's subdivision paths. Source: India Code the-provincial-small-cause-courts-act-1887. -/
def index : ActIndex := {
  id := "provincial-small-cause-courts-act-1887", title := "Provincial Small Cause Courts Act, 1887",
  sections := s1}

theorem section_count : index.sections.length = 37 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ProvincialSmallCauseCourtsAct1887
