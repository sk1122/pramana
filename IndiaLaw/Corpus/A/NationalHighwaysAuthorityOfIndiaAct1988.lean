import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.NationalHighwaysAuthorityOfIndiaAct1988
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)"]),
    ("3", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)"]),
    ("4", [""]),
    ("5", ["", "(a)"]),
    ("6", [""]),
    ("7", ["(1)", "(2)", "(3)"]),
    ("8", ["", "(a)"]),
    ("9", ["(1)", "(2)"]),
    ("10", [""]),
    ("11", [""]),
    ("12", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(2)"]),
    ("13", [""]),
    ("14", [""]),
    ("15", ["(1)", "(2)", "(3)"]),
    ("16", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(3)", "(3)(a)"]),
    ("17", ["", "(a)", "(b)"]),
    ("18", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("19", [""]),
    ("20", [""]),
    ("21", ["(1)", "(2)", "(3)"]),
    ("22", [""]),
    ("23", [""]),
    ("24", [""]),
    ("25", [""]),
    ("26", [""]),
    ("27", [""]),
    ("28", ["(1)", "(2)"]),
    ("29", [""]),
    ("30", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("31", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("32", ["(1)", "(1)(a)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)", "(3)(a)", "(4)"]),
    ("33", ["(1)", "(2)"]),
    ("34", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(dd)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)"]),
    ("35", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)"]),
    ("36", ["(1)", "(2)"]),
    ("37", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)"])]


/-- National Highways Authority of India Act, 1988: every section's subdivision paths. Source: India Code the-national-highways-authority-of-india-act-1988. -/
def index : ActIndex := {
  id := "national-highways-authority-of-india-act-1988", title := "National Highways Authority of India Act, 1988",
  sections := s1}

theorem section_count : index.sections.length = 37 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.NationalHighwaysAuthorityOfIndiaAct1988
