import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.NationalInvestigationAgencyAct2008
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("2", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(2)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)", "(3)"]),
    ("5", ["(1)", "(2)"]),
    ("6", [""]),
    ("7", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)", "(9)"]),
    ("8", ["", "(a)"]),
    ("9", [""]),
    ("10", [""]),
    ("11", ["(1)", "(2)", "(8)", "(9)"]),
    ("12", [""]),
    ("13", ["(1)", "(2)", "(2)(a)", "(3)"]),
    ("14", ["(1)", "(2)"]),
    ("15", ["(1)", "(2)", "(3)"]),
    ("16", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("17", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(4)"]),
    ("18", [""]),
    ("19", [""]),
    ("20", [""]),
    ("21", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("22", ["(1)", "(2)", "(2)(i)", "(2)(ii)", "(2)(iii)", "(3)", "(4)"]),
    ("23", [""]),
    ("24", ["(1)", "(2)"]),
    ("25", ["(1)", "(2)", "(2)(a)", "(2)(b)"]),
    ("26", ["", "(a)", "(b)", "(c)", "(d)", "(e)"])]


/-- National Investigation Agency Act, 2008: every section's subdivision paths. Source: India Code the-national-investigation-agency-act-2008. -/
def index : ActIndex := {
  id := "national-investigation-agency-act-2008", title := "National Investigation Agency Act, 2008",
  sections := s1}

theorem section_count : index.sections.length = 26 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["11"] := by decide +kernel

end IndiaLaw.Corpus.A.NationalInvestigationAgencyAct2008
