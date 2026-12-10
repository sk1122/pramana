import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.AncientMonumentsPreservationAct1904
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)"]),
    ("2", ["", "(1)", "(1)(a)", "(1)(b)", "(2)", "(3)", "(4)", "(1)#2", "(2)#2", "(5)"]),
    ("3", ["(1)", "(2)", "(3)", "(4)"]),
    ("4", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("5", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(4)", "(5)", "(6)", "(7)", "(8)"]),
    ("6", ["(1)", "(2)", "(3)"]),
    ("7", ["(1)", "(2)", "(3)"]),
    ("8", [""]),
    ("9", ["(1)", "(2)"]),
    ("10", ["(1)", "(2)", "(2)(a)", "(3)"]),
    ("10A", ["(1)", "(1)(a)", "(2)", "(3)", "(4)"]),
    ("11", ["(1)", "(2)"]),
    ("12", [""]),
    ("13", ["(1)", "(2)", "(2)(a)"]),
    ("14", ["", "(a)"]),
    ("15", ["(1)", "(2)"]),
    ("16", [""]),
    ("17", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("18", ["(1)", "(2)", "(3)", "(4)", "(5)", "(5)(a)", "(5)(b)"]),
    ("19", ["(1)", "(2)", "(2)(a)"]),
    ("20", ["(1)", "(2)"]),
    ("20A", ["(1)", "(2)"]),
    ("20B", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)", "(4)"]),
    ("20C", [""]),
    ("21", ["(1)"]),
    ("22", [""]),
    ("23", ["(1)", "(2)"]),
    ("24", [""])]


/-- Ancient Monuments Preservation Act, 1904: every section's subdivision paths. Source: India Code the-ancient-monuments-preservation-act-1904. -/
def index : ActIndex := {
  id := "ancient-monuments-preservation-act-1904", title := "Ancient Monuments Preservation Act, 1904",
  sections := s1}

theorem section_count : index.sections.length = 28 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["5"] := by decide +kernel

end IndiaLaw.Corpus.A.AncientMonumentsPreservationAct1904
