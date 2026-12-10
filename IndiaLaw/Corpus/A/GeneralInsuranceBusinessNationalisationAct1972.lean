import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.GeneralInsuranceBusinessNationalisationAct1972
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", ["", "(a)", "(b)", "(ba)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)", "(n)", "(o)", "(oa)", "(p)", "(q)"]),
    ("4", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("5", ["(1)", "(2)"]),
    ("6", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("7", ["(1)", "(2)", "(3)"]),
    ("8", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("9", ["(1)", "(2)", "(3)"]),
    ("10", [""]),
    ("10A", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("10B", [""]),
    ("11", ["(1)", "(2)"]),
    ("12", ["(1)", "(2)", "(3)"]),
    ("13", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(e)(i)", "(2)"]),
    ("14", ["(1)", "(2)"]),
    ("15", [""]),
    ("16", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)"]),
    ("17", [""]),
    ("17A", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("18", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(2)"]),
    ("19", ["(1)", "(2)", "(3)", "(4)"]),
    ("20", ["(1)", "(2)"]),
    ("21", ["(1)", "(2)", "(3)"]),
    ("22", [""]),
    ("23", [""]),
    ("24", ["(1)", "(2)"]),
    ("24A", [""]),
    ("24B", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(b)(i)", "(2)(b)(i)#2", "(2)(b)(ii)", "(2)(b)(iii)"]),
    ("25", [""]),
    ("26", [""]),
    ("27", [""]),
    ("28", ["(1)", "(1)(a)", "(1)(b)", "(1)(d)", "(1)(e)", "(2)", "(3)"]),
    ("29", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)"]),
    ("30", [""]),
    ("30A", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("31", [""]),
    ("31A", [""]),
    ("32", [""]),
    ("33", [""]),
    ("34", [""]),
    ("35", [""]),
    ("35A", [""]),
    ("36", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(2)"]),
    ("37", [""]),
    ("38", [""]),
    ("38A", ["", "(a)", "(b)"]),
    ("39", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(ba)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(ea)", "(2)(eb)", "(2)(f)", "(3)"])]


/-- General Insurance Business Nationalisation Act, 1972: every section's subdivision paths. Source: India Code the-general-insurance-business-nationalisation-act-1972. -/
def index : ActIndex := {
  id := "general-insurance-business-nationalisation-act-1972", title := "General Insurance Business Nationalisation Act, 1972",
  sections := s1}

theorem section_count : index.sections.length = 48 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.GeneralInsuranceBusinessNationalisationAct1972
