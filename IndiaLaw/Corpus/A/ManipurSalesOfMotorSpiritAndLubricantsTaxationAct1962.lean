import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ManipurSalesOfMotorSpiritAndLubricantsTaxationAct1962
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)"]),
    ("3", ["(1)", "(1)(i)", "(2)", "(3)", "(3)(i)", "(3)(ii)", "(4)"]),
    ("4", ["(1)", "(2)"]),
    ("5", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("6", ["(1)", "(1)(a)", "(1)(a)(i)", "(2)"]),
    ("7", [""]),
    ("8", ["(1)", "(2)", "(3)", "(4)"]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", ["(1)", "(2)"]),
    ("13", ["(1)", "(1)(a)", "(1)(a)(i)", "(1)(a)(ii)", "(1)(a)(iii)", "(2)"]),
    ("14", ["(1)", "(2)", "(3)", "(4)", "(5)", "(5)(a)", "(6)"]),
    ("15", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("16", ["(1)", "(2)"]),
    ("17", ["(1)", "(2)"]),
    ("18", [""]),
    ("19", [""]),
    ("20", [""]),
    ("21", [""]),
    ("22", ["", "(a)", "(b)", "(c)"]),
    ("23", ["", "(a)"]),
    ("24", [""]),
    ("25", [""]),
    ("26", ["(1)", "(2)"]),
    ("27", ["", "(a)"]),
    ("28", [""]),
    ("29", ["(1)", "(1)(a)"]),
    ("30", [""]),
    ("31", ["(1)", "(2)"]),
    ("32", [""]),
    ("33", [""]),
    ("34", ["", "(a)"]),
    ("35", ["", "(a)"]),
    ("36", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(3)", "(4)"]),
    ("37", ["", "(a)"])]


/-- Manipur Sales of Motor Spirit and Lubricants Taxation Act, 1962: every section's subdivision paths. Source: India Code the-manipur-sales-of-motor-spirit-and-lubricants-taxation-act-1962. -/
def index : ActIndex := {
  id := "manipur-sales-of-motor-spirit-and-lubricants-taxation-act-1962", title := "Manipur Sales of Motor Spirit and Lubricants Taxation Act, 1962",
  sections := s1}

theorem section_count : index.sections.length = 37 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ManipurSalesOfMotorSpiritAndLubricantsTaxationAct1962
