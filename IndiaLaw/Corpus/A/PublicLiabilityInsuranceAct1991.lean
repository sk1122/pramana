import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PublicLiabilityInsuranceAct1991
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(g)(i)", "(g)(ii)", "(h)", "(ha)", "(ha)(i)", "(j)", "(k)"]),
    ("3", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(2)", "(2)(i)", "(2)(ii)"]),
    ("4", ["(1)", "(1)(i)", "(2)", "(2B)", "(2C)", "(2D)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)"]),
    ("5", [""]),
    ("6", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1A)", "(2)", "(3)"]),
    ("7", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(4)", "(5)", "(6)", "(7)", "(8)", "(9)"]),
    ("7A", ["(1)", "(1A)", "(1A)(a)", "(1A)(b)", "(1A)(c)", "(2)", "(3)"]),
    ("8", ["(1)", "(2)"]),
    ("9", [""]),
    ("10", [""]),
    ("11", ["(1)", "(2)", "(3)", "(4)"]),
    ("12", ["", "(a)"]),
    ("13", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(4)"]),
    ("14", ["(1)", "(2)"]),
    ("15", ["(1)", "(2)", "(3)", "(4)"]),
    ("15A", ["(1)", "(2)"]),
    ("15B", ["(1)", "(2)", "(3)", "(4)"]),
    ("16", [""]),
    ("17", ["(1)", "(2)"]),
    ("17A", [""]),
    ("17B", ["(1)", "(1)(a)", "(2)", "(3)", "(3)(a)", "(3)(b)"]),
    ("18", ["", "(a)"]),
    ("19", [""]),
    ("20", [""]),
    ("21", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)"]),
    ("22", [""]),
    ("23", ["(1)", "(2)", "(2)(aa)", "(2)(ab)", "(2)(ac)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(ea)", "(2)(eb)", "(2)(ec)", "(2)(ed)", "(2)(ee)", "(2)(f)", "(3)"])]


/-- Public Liability Insurance Act, 1991: every section's subdivision paths. Source: India Code the-public-liability-insurance-act-1991. -/
def index : ActIndex := {
  id := "public-liability-insurance-act-1991", title := "Public Liability Insurance Act, 1991",
  sections := s1}

theorem section_count : index.sections.length = 28 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PublicLiabilityInsuranceAct1991
