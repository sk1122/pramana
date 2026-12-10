import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.InlandWaterwaysAuthorityOfIndiaAct1985
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(i)(i)", "(j)", "(k)"]),
    ("3", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(4)"]),
    ("4", [""]),
    ("4A", ["", "(a)"]),
    ("5", ["(1)", "(2)"]),
    ("5A", ["(1)", "(2)", "(3)"]),
    ("6", ["(1)", "(1)(a)", "(2)", "(3)", "(4)"]),
    ("7", ["", "(a)"]),
    ("8", ["(1)", "(2)"]),
    ("9", ["(1)", "(2)"]),
    ("10", [""]),
    ("11", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(2)", "(3)"]),
    ("12", [""]),
    ("13", ["(1)", "(2)", "(3)"]),
    ("14", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(k)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(3)", "(4)", "(5)"]),
    ("15", [""]),
    ("16", [""]),
    ("17", ["(1)", "(2)"]),
    ("18", [""]),
    ("18A", [""]),
    ("19", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(2)(a)", "(2)(b)"]),
    ("20", [""]),
    ("21", [""]),
    ("22", [""]),
    ("23", [""]),
    ("24", [""]),
    ("25", ["(1)", "(2)"]),
    ("26", [""]),
    ("27", ["(1)", "(1)(a)", "(2)"]),
    ("28", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("29", [""]),
    ("30", [""]),
    ("31", [""]),
    ("32", ["(1)", "(2)"]),
    ("33", ["(1)", "(1)(a)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)", "(3)(a)", "(4)"]),
    ("34", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(hb)"]),
    ("35", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(k)", "(2)(l)", "(3)"]),
    ("35A", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("36", [""]),
    ("37", ["(1)", "(2)"]),
    ("38", ["", "(a)", "(b)"])]


/-- Inland Waterways Authority of India Act, 1985: every section's subdivision paths. Source: India Code the-inland-waterways-authority-of-india-act-1985. -/
def index : ActIndex := {
  id := "inland-waterways-authority-of-india-act-1985", title := "Inland Waterways Authority of India Act, 1985",
  sections := s1}

theorem section_count : index.sections.length = 42 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.InlandWaterwaysAuthorityOfIndiaAct1985
