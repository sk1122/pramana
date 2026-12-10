import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.BengalAgraAndAssamCivilCourtsAct1887
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(2)"]),
    ("6", [""]),
    ("7", [""]),
    ("8", ["", "(1)", "(2)", "(1)#2"]),
    ("10", ["(1)", "(2)"]),
    ("11", ["(1)", "(2)", "(3)", "(4)"]),
    ("12", ["", "(a)", "(b)", "(c)"]),
    ("13", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("14", ["(1)"]),
    ("15", ["(1)", "(2)", "(3)"]),
    ("16", [""]),
    ("17", ["(1)"]),
    ("18", ["", "(1)", "(1)#2", "(2)", "(2)#2", "(2)(b)", "(2)(a)", "(2)(b)#2", "(2)(b)(ii)"]),
    ("20", ["(1)", "(2)"]),
    ("21", ["(1)", "(1)(a)", "(2)", "(3)", "(4)", "(4)(a)", "(4)(a)#2", "(4)(b)", "(4)(b)#2", "(4)(a)#3"]),
    ("22", ["(1)", "(2)", "(3)"]),
    ("23", ["(1)", "(2)", "(2)(a)", "(2)(d)", "(3)", "(3)(i)"]),
    ("24", ["(1)"]),
    ("25", ["", "(i)", "(ii)", "(3)", "(3)(b)", "(3)(b)#2", "(3)(c)", "(3)#2"]),
    ("27", [""]),
    ("28", [""]),
    ("29", [""]),
    ("35", [""]),
    ("36", ["(1)", "(1)(a)", "(2)", "(3)", "(4)"]),
    ("37", ["(1)"]),
    ("38", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("39", [""]),
    ("40", ["(1)", "(2)"])]


/-- Bengal Agra and Assam Civil Courts Act, 1887: every section's subdivision paths. Source: India Code the-bengal-agra-and-assam-civil-courts-act-1887. -/
def index : ActIndex := {
  id := "bengal-agra-and-assam-civil-courts-act-1887", title := "Bengal Agra and Assam Civil Courts Act, 1887",
  sections := s1}

theorem section_count : index.sections.length = 29 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["2", "25"] := by decide +kernel

end IndiaLaw.Corpus.A.BengalAgraAndAssamCivilCourtsAct1887
