import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.TerroristAffectedAreasSpecialCourtsAct1984
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(i)(i)", "(1)(j)", "(2)"]),
    ("3", ["(1)", "(1)(a)", "(2)", "(2)(a)"]),
    ("4", ["(1)", "(1)(a)", "(2)", "(2)(a)"]),
    ("5", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("6", [""]),
    ("7", ["(1)", "(1)(a)", "(2)", "(3)", "(4)"]),
    ("8", ["(1)", "(2)"]),
    ("9", ["(1)", "(2)", "(3)"]),
    ("10", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("11", [""]),
    ("12", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(4)"]),
    ("13", [""]),
    ("14", ["(1)", "(2)", "(3)"]),
    ("15", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)", "(4)", "(5)", "(5)(a)", "(6)"]),
    ("15A", [""]),
    ("16", ["(1)", "(2)"]),
    ("17", [""]),
    ("18", [""]),
    ("19", ["(1)", "(2)"]),
    ("20", ["", "(1)", "(1)(a)", "(2)", "(2)(a)", "(2)(b)"]),
    ("21", ["(1)", "(2)", "(2)(i)", "(2)(ii)", "(2)(iv)", "(2)(iv)(v)", "(2)(iv)(vi)", "(2)(iv)(vii)"])]


/-- Terrorist Affected Areas Special Courts Act, 1984: every section's subdivision paths. Source: India Code the-terrorist-affected-areas-special-courts-act-1984. -/
def index : ActIndex := {
  id := "terrorist-affected-areas-special-courts-act-1984", title := "Terrorist Affected Areas Special Courts Act, 1984",
  sections := s1}

theorem section_count : index.sections.length = 22 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.TerroristAffectedAreasSpecialCourtsAct1984
