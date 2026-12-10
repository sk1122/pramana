import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PoliceAct1861
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", [""]),
    ("4", [""]),
    ("5", [""]),
    ("6", [""]),
    ("7", ["", "(b)", "(c)", "(d)"]),
    ("8", [""]),
    ("9", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)"]),
    ("10", [""]),
    ("12", [""]),
    ("13", [""]),
    ("14", [""]),
    ("15", ["(1)", "(2)", "(4)", "(5)", "(6)"]),
    ("15A", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)", "(5)", "(6)", "(1)#2", "(1)(a)", "(1)(b)", "(3)#2", "(4)", "(5)#2", "(5)(a)", "(5)(a)(ii)", "(5)(a)(iii)", "(5)(a)(iv)", "(5)(a)#2"]),
    ("16", ["(1)", "(3)"]),
    ("17", [""]),
    ("18", [""]),
    ("19", [""]),
    ("20", [""]),
    ("21", [""]),
    ("22", [""]),
    ("23", [""]),
    ("24", [""]),
    ("25", [""]),
    ("26", ["(1)"]),
    ("27", ["(1)"]),
    ("28", [""]),
    ("29", [""]),
    ("30", ["(1)", "(2)", "(3)", "(4)"]),
    ("30A", ["(1)"]),
    ("31", [""]),
    ("32", [""]),
    ("33", [""]),
    ("34", ["", "(ii)", "(a)"]),
    ("35", [""]),
    ("36", [""]),
    ("37", [""]),
    ("41", [""]),
    ("43", [""]),
    ("44", [""]),
    ("45", ["", "(1)", "(2)", "(5)", "(1)#2", "(2)#2", "(2)(a)", "(2)(b)"]),
    ("47", [""])]


/-- Police Act, 1861: every section's subdivision paths. Source: India Code the-police-act-1861. -/
def index : ActIndex := {
  id := "police-act-1861", title := "Police Act, 1861",
  sections := s1}

theorem section_count : index.sections.length = 43 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["15", "15A", "16", "45"] := by decide +kernel

end IndiaLaw.Corpus.A.PoliceAct1861
