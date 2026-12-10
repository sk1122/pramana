import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CattleTrespassAct1871
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)"]),
    ("2", [""]),
    ("3", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("4", [""]),
    ("5", [""]),
    ("6", [""]),
    ("7", [""]),
    ("8", ["", "(a)"]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", ["(1)", "(2)", "(3)", "(1)#2", "(2)#2", "(3)#2"]),
    ("12B", ["(1)", "(1)(i)", "(1)(i)(a)", "(2)", "(3)", "(3)(a)", "(3)(b)"]),
    ("13", [""]),
    ("14", ["", "(a)"]),
    ("15", [""]),
    ("16", ["", "(a)"]),
    ("17", [""]),
    ("18", [""]),
    ("19", [""]),
    ("20", [""]),
    ("21", [""]),
    ("22", [""]),
    ("23", [""]),
    ("24", [""]),
    ("25", [""]),
    ("26", ["(1)", "(2)", "(1)#2", "(2)#2", "(2)(b)", "(2)(b)#2", "(3)", "(3)(c)"]),
    ("27", [""]),
    ("27A", [""]),
    ("27B", ["(1)", "(2)", "(3)", "(4)"]),
    ("27C", [""]),
    ("28", ["(1)", "(2)"]),
    ("29", [""]),
    ("30", [""]),
    ("31", ["", "(a)"]),
    ("32", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)", "(1)#2", "(2)#2", "(2)(ii)", "(2)(ii)(iii)", "(2)(ii)(iv)", "(3)#2", "(4)"])]


/-- Cattle Trespass Act, 1871: every section's subdivision paths. Source: India Code the-cattle-trespass-act-1871. -/
def index : ActIndex := {
  id := "cattle-trespass-act-1871", title := "Cattle Trespass Act, 1871",
  sections := s1}

theorem section_count : index.sections.length = 36 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CattleTrespassAct1871
