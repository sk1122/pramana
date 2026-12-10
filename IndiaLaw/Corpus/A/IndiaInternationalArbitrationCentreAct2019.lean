import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.IndiaInternationalArbitrationCentreAct2019
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(1)(l)", "(1)(m)", "(2)"]),
    ("3", ["(1)", "(2)"]),
    ("4", ["(1)", "(2)"]),
    ("5", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("6", ["(1)", "(2)", "(3)", "(4)"]),
    ("7", [""]),
    ("8", ["(1)", "(2)", "(3)", "(4)"]),
    ("9", [""]),
    ("10", ["(1)", "(2)"]),
    ("11", ["(1)", "(1)(a)", "(2)", "(3)"]),
    ("12", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("13", [""]),
    ("14", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)"]),
    ("15", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)"]),
    ("16", ["", "(a)"]),
    ("17", [""]),
    ("18", ["(1)", "(1)(a)", "(2)"]),
    ("19", ["(1)", "(2)", "(3)"]),
    ("20", ["(1)", "(2)", "(3)", "(4)", "(5)", "(5)(a)", "(5)(b)", "(6)"]),
    ("21", ["(1)", "(2)", "(3)"]),
    ("22", [""]),
    ("23", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("24", [""]),
    ("25", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(2)", "(3)"]),
    ("26", ["(1)", "(2)", "(3)", "(4)"]),
    ("27", [""]),
    ("28", ["(1)", "(2)", "(3)", "(4)"]),
    ("29", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("30", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)"]),
    ("31", ["(1)", "(2)", "(2)(a)", "(2)(aa)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)"]),
    ("32", [""]),
    ("33", [""]),
    ("34", ["(1)", "(2)"]),
    ("35", ["(1)", "(2)"])]


/-- India International Arbitration Centre Act, 2019: every section's subdivision paths. Source: India Code the-india-international-arbitration-centre-act-2019. -/
def index : ActIndex := {
  id := "india-international-arbitration-centre-act-2019", title := "India International Arbitration Centre Act, 2019",
  sections := s1}

theorem section_count : index.sections.length = 35 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.IndiaInternationalArbitrationCentreAct2019
