import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.HotelReceiptsTaxAct1980
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(1)", "(1)(a)", "(1)(b)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)", "(9)", "(10)", "(10)(a)"]),
    ("3", ["(1)", "(2)", "(3)", "(3)(i)"]),
    ("4", ["(1)", "(2)", "(2)(a)", "(3)"]),
    ("5", ["(1)", "(1)(a)", "(2)", "(2)(a)", "(2)(a)(i)", "(2)(a)(ii)"]),
    ("6", ["(1)", "(2)"]),
    ("7", ["(1)", "(1)(i)", "(1)(ii)", "(1)(iii)", "(2)"]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", ["(1)", "(2)", "(3)"]),
    ("10", ["(1)", "(2)"]),
    ("11", ["", "(a)"]),
    ("12", ["(1)", "(1)(i)", "(2)"]),
    ("13", ["", "(a)"]),
    ("14", ["(1)", "(2)", "(2)(i)", "(3)", "(4)", "(5)"]),
    ("15", ["(1)", "(1)(a)", "(1)(a)(i)", "(1)(a)(ii)", "(1)(a)(iii)", "(2)"]),
    ("16", ["", "(a)", "(a)(i)", "(a)(ii)"]),
    ("17", [""]),
    ("18", ["(1)", "(2)", "(3)", "(3)(a)", "(4)", "(5)"]),
    ("19", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)"]),
    ("20", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("21", [""]),
    ("22", ["(1)", "(2)", "(2)(a)", "(3)"]),
    ("23", ["(1)", "(2)", "(3)", "(4)", "(4)(a)", "(5)"]),
    ("24", [""]),
    ("25", ["(1)", "(2)"]),
    ("26", ["(1)", "(1)(i)", "(1)(ii)", "(2)", "(2)(i)"]),
    ("27", ["", "(i)", "(ii)", "(ii)(a)"]),
    ("28", [""]),
    ("29", ["", "(i)", "(ii)"]),
    ("30", ["", "(i)", "(ii)"]),
    ("31", [""]),
    ("32", [""]),
    ("33", ["(1)", "(2)"]),
    ("34", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(3)", "(4)"]),
    ("35", [""]),
    ("36", [""]),
    ("37", [""])]


/-- Hotel Receipts Tax Act, 1980: every section's subdivision paths. Source: India Code the-hotel-receipts-tax-act-1980. -/
def index : ActIndex := {
  id := "hotel-receipts-tax-act-1980", title := "Hotel Receipts Tax Act, 1980",
  sections := s1}

theorem section_count : index.sections.length = 37 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.HotelReceiptsTaxAct1980
