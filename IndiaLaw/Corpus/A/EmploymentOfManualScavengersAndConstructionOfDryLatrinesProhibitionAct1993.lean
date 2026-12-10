import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.EmploymentOfManualScavengersAndConstructionOfDryLatrinesProhibitionAct1993
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)", "(n)"]),
    ("3", ["(1)", "(1)(a)", "(2)", "(2)(i)", "(2)(ii)"]),
    ("4", [""]),
    ("5", ["(1)", "(2)"]),
    ("6", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)"]),
    ("7", [""]),
    ("8", [""]),
    ("9", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)"]),
    ("10", ["(1)", "(2)"]),
    ("11", ["(1)", "(2)"]),
    ("12", ["", "(a)"]),
    ("13", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)", "(4)", "(4)(a)", "(4)(b)", "(5)", "(6)"]),
    ("14", [""]),
    ("15", ["(1)", "(2)", "(2)(a)"]),
    ("16", [""]),
    ("17", ["(1)", "(2)", "(3)"]),
    ("18", [""]),
    ("19", [""]),
    ("20", [""]),
    ("21", ["(1)", "(2)"]),
    ("22", ["(1)", "(2)", "(2)(i)", "(2)(ii)", "(3)"]),
    ("23", ["(1)", "(2)", "(2)(i)", "(2)(ii)", "(2)(iii)", "(3)"]),
    ("24", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)"])]


/-- Employment of Manual Scavengers and Construction of Dry Latrines Prohibition Act, 1993: every section's subdivision paths. Source: India Code the-employment-of-manual-scavengers-and-construction-of-dry-latrines-prohibition-act-1993. -/
def index : ActIndex := {
  id := "employment-of-manual-scavengers-and-construction-of-dry-latrines-prohibition-act-1993", title := "Employment of Manual Scavengers and Construction of Dry Latrines Prohibition Act, 1993",
  sections := s1}

theorem section_count : index.sections.length = 24 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.EmploymentOfManualScavengersAndConstructionOfDryLatrinesProhibitionAct1993
