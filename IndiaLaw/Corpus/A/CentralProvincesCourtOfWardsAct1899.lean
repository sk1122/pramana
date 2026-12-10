import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CentralProvincesCourtOfWardsAct1899
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)"]),
    ("3", [""]),
    ("4", [""]),
    ("5", ["(1)", "(1)(a)", "(1)(b)", "(1)(b)(i)", "(1)(b)(ii)", "(2)"]),
    ("6", ["(1)", "(2)"]),
    ("7", ["(1)", "(1)(a)", "(2)"]),
    ("8", [""]),
    ("9", [""]),
    ("10", ["(1)", "(2)", "(3)", "(4)"]),
    ("11", [""]),
    ("12", ["(1)", "(2)"]),
    ("13", ["(1)", "(2)", "(3)"]),
    ("14", [""]),
    ("15", ["(1)", "(2)", "(3)"]),
    ("16", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)"]),
    ("17", [""]),
    ("18", ["(1)", "(2)"]),
    ("19", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("20", [""]),
    ("21", ["", "(a)"]),
    ("22", [""]),
    ("23", [""]),
    ("24", [""]),
    ("25", [""]),
    ("26", [""]),
    ("27", [""]),
    ("28", [""]),
    ("29", [""]),
    ("30", [""]),
    ("31", ["(1)", "(2)"]),
    ("32", [""]),
    ("33", [""]),
    ("34", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(c)(i)", "(2)"]),
    ("35", ["(1)", "(2)"]),
    ("36", [""]),
    ("37", ["", "(a)", "(b)", "(c)"]),
    ("38", [""]),
    ("39", [""]),
    ("40", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(3)"]),
    ("41", [""])]


/-- Central Provinces Court of Wards Act, 1899: every section's subdivision paths. Source: India Code the-central-provinces-court-of-wards-act-1899. -/
def index : ActIndex := {
  id := "central-provinces-court-of-wards-act-1899", title := "Central Provinces Court of Wards Act, 1899",
  sections := s1}

theorem section_count : index.sections.length = 41 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CentralProvincesCourtOfWardsAct1899
