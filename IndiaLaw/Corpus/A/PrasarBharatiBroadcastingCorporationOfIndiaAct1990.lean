import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PrasarBharatiBroadcastingCorporationOfIndiaAct1990
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)", "(n)", "(o)", "(p)", "(q)", "(r)", "(s)", "(t)", "(u)", "(v)", "(w)", "(x)"]),
    ("3", ["(1)", "(2)", "(3)", "(4)", "(5)", "(5)(a)", "(5)(b)", "(5)(c)", "(5)(d)", "(5)(e)", "(5)(f)", "(5)(g)", "(5)(h)", "(6)", "(7)", "(8)", "(8)(a)"]),
    ("4", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)", "(4)"]),
    ("5", [""]),
    ("6", ["(1)", "(2A)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)"]),
    ("7", ["(1)", "(2)", "(3)", "(3)(a)", "(4)", "(5)", "(6)"]),
    ("8", ["(1)", "(2)", "(3)", "(4)"]),
    ("9", ["(1)", "(2)"]),
    ("10", ["(1)", "(2)"]),
    ("11", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("11A", ["(1)", "(2)"]),
    ("11B", ["(1)", "(2)"]),
    ("12", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(2)(m)", "(2)(n)", "(2)(o)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)", "(3)(f)", "(4)", "(5)", "(6)", "(7)"]),
    ("13", ["(1)", "(2)"]),
    ("14", ["(1)", "(2)", "(2)(i)", "(2)(ii)", "(3)", "(4)", "(5)", "(6)"]),
    ("15", ["(1)", "(1)(i)", "(1)(ii)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)"]),
    ("16", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("17", ["", "(i)"]),
    ("18", ["(1)", "(2)", "(3)"]),
    ("19", [""]),
    ("20", ["(1)", "(1)(a)", "(1)(a)(i)", "(2)"]),
    ("21", ["(1)", "(2)", "(3)", "(4)"]),
    ("22", [""]),
    ("23", ["(1)", "(2)", "(3)"]),
    ("24", [""]),
    ("25", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(4)", "(5)"]),
    ("26", [""]),
    ("27", [""]),
    ("28", [""]),
    ("29", [""]),
    ("30", [""]),
    ("31", ["(1)", "(2)"]),
    ("32", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(ff)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)"]),
    ("33", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)"]),
    ("34", [""]),
    ("35", [""])]


/-- Prasar Bharati Broadcasting Corporation of India Act, 1990: every section's subdivision paths. Source: India Code the-prasar-bharati-broadcasting-corporation-of-india-act-1990. -/
def index : ActIndex := {
  id := "prasar-bharati-broadcasting-corporation-of-india-act-1990", title := "Prasar Bharati Broadcasting Corporation of India Act, 1990",
  sections := s1}

theorem section_count : index.sections.length = 37 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["6"] := by decide +kernel

end IndiaLaw.Corpus.A.PrasarBharatiBroadcastingCorporationOfIndiaAct1990
