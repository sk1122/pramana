import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CoalBearingAreasAcquisitionAndDevelopmentAct1957
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(cc)", "(d)", "(e)", "(f)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)", "(4)"]),
    ("5", ["", "(a)"]),
    ("6", ["(1)", "(2)"]),
    ("7", ["(1)", "(2)"]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", ["(1)", "(2)", "(2)(a)", "(2)(b)"]),
    ("9A", [""]),
    ("10", ["(1)", "(2)"]),
    ("11", ["(1)", "(2)"]),
    ("12", [""]),
    ("13", ["(1)", "(1)(i)", "(1)(ii)", "(1)(iii)", "(1)(iv)", "(2)", "(2)(i)", "(2)(ii)", "(2)(iii)", "(2)(iv)", "(3)", "(4)", "(5)", "(5)(a)", "(5)(b)", "(5)(c)", "(5)(d)", "(5)(e)", "(5A)", "(6)", "(7)"]),
    ("14", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)", "(8)(i)", "(8)(ii)", "(8)(iii)", "(8)(iv)"]),
    ("15", [""]),
    ("16", [""]),
    ("17", ["(1)", "(2)", "(3)"]),
    ("18", [""]),
    ("18A", [""]),
    ("19", [""]),
    ("20", ["(1)", "(2)", "(3)", "(4)"]),
    ("21", [""]),
    ("22", [""]),
    ("23", [""]),
    ("24", ["", "(a)", "(a)(i)"]),
    ("25", ["(1)", "(2)"]),
    ("26", [""]),
    ("27", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)"]),
    ("28", ["(1)", "(2)", "(3)", "(3A)", "(4)"])]


/-- Coal Bearing Areas Acquisition and Development Act, 1957: every section's subdivision paths. Source: India Code the-coal-bearing-areas-acquisition-and-development-act-1957. -/
def index : ActIndex := {
  id := "coal-bearing-areas-acquisition-and-development-act-1957", title := "Coal Bearing Areas Acquisition and Development Act, 1957",
  sections := s1}

theorem section_count : index.sections.length = 30 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CoalBearingAreasAcquisitionAndDevelopmentAct1957
