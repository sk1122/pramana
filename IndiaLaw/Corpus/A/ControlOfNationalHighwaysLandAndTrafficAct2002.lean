import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ControlOfNationalHighwaysLandAndTrafficAct2002
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(b)", "(c)", "(d)", "(da)", "(e)", "(e)(i)", "(e)(ii)", "(f)", "(g)", "(h)", "(i)", "(j)", "(j)(i)", "(k)", "(m)", "(m)(i)", "(n)"]),
    ("3", ["(1)", "(1)(a)", "(2)", "(3)"]),
    ("4", [""]),
    ("12", [""]),
    ("13", [""]),
    ("14", [""]),
    ("15", [""]),
    ("16", [""]),
    ("17", ["", "(a)"]),
    ("18", [""]),
    ("19", [""]),
    ("20", ["(1)", "(1)(a)", "(2)"]),
    ("21", [""]),
    ("22", [""]),
    ("23", ["(1)", "(2)", "(3)"]),
    ("24", ["(1)", "(2)", "(2)(i)", "(3)", "(3)(i)", "(3)(ii)", "(3)(iii)", "(4)", "(5)"]),
    ("25", [""]),
    ("26", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(7)(a)", "(7)(a)(i)", "(8)", "(8)(a)", "(9)", "(9)(a)", "(9)(b)", "(9)(c)"]),
    ("27", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("28", ["(1)", "(2)", "(3)"]),
    ("29", ["(1)", "(2)", "(3)", "(4)"]),
    ("30", ["(1)", "(2)"]),
    ("31", ["(1)", "(2)"]),
    ("32", [""]),
    ("33", [""]),
    ("34", ["(1)", "(2)", "(3)"]),
    ("35", [""]),
    ("36", ["(1)", "(2)"]),
    ("37", ["(1)", "(2)", "(3)", "(4)"]),
    ("38", ["(1)", "(2)", "(3)", "(3)(i)", "(4)"]),
    ("39", ["(1)", "(2)"]),
    ("40", [""]),
    ("41", [""]),
    ("42", [""]),
    ("43", [""]),
    ("44", [""]),
    ("45", [""]),
    ("46", ["(1)", "(2)", "(2)(a)"]),
    ("47", [""]),
    ("48", [""]),
    ("49", ["(1)", "(2)"]),
    ("50", ["(1)", "(2)", "(2)(a)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(2)(m)", "(2)(n)", "(2)(o)", "(2)(p)", "(2)(q)", "(2)(r)", "(2)(s)", "(2)(t)", "(2)(u)", "(2)(v)", "(2)(w)", "(3)"])]


/-- Control of National Highways Land and Traffic Act, 2002: every section's subdivision paths. Source: India Code the-control-of-national-highways-land-and-traffic-act-2002. -/
def index : ActIndex := {
  id := "control-of-national-highways-land-and-traffic-act-2002", title := "Control of National Highways Land and Traffic Act, 2002",
  sections := s1}

theorem section_count : index.sections.length = 43 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ControlOfNationalHighwaysLandAndTrafficAct2002
