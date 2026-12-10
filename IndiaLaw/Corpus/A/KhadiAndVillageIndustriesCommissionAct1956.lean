import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.KhadiAndVillageIndustriesCommissionAct1956
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(cc)", "(d)", "(f)", "(ff)", "(h)", "(i)"]),
    ("4", ["(1)", "(1A)", "(2)", "(2)(a)", "(2)(b)", "(2)(b)(i)", "(2)(b)(ii)", "(2)(b)(iii)", "(2)(ba)", "(2)(c)", "(3)"]),
    ("5", ["(1)", "(1A)", "(2)", "(3)"]),
    ("5A", [""]),
    ("6", ["", "(a)"]),
    ("6A", ["", "(a)"]),
    ("7", [""]),
    ("8", [""]),
    ("9", ["(1)", "(2)", "(3)"]),
    ("10", ["(1)", "(2)", "(3)"]),
    ("11", [""]),
    ("12", ["(1)", "(2)", "(3)"]),
    ("12A", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(2)", "(3)", "(4)", "(4)(a)", "(4)(b)", "(4)(c)"]),
    ("13", ["(1)", "(2)"]),
    ("14", [""]),
    ("15", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)"]),
    ("16", [""]),
    ("17", [""]),
    ("17A", [""]),
    ("18", ["(1)", "(1A)", "(1A)(a)", "(1A)(b)", "(1A)(c)", "(1B)", "(1B)(a)", "(1B)(b)", "(1B)(c)", "(2)"]),
    ("19", [""]),
    ("19A", ["(1)", "(2)"]),
    ("19B", ["(1)", "(2)", "(3)", "(4)"]),
    ("20", ["(1)", "(2)", "(3)", "(4)"]),
    ("21", [""]),
    ("22", [""]),
    ("23", ["(1)", "(2)", "(3)", "(4)"]),
    ("24", ["(1)", "(2)", "(3)"]),
    ("24A", [""]),
    ("25", ["(1)", "(2)", "(2)(a)", "(3)"]),
    ("26", ["(1)", "(2)", "(2)(a)", "(2)(aa)", "(2)(ab)", "(2)(ac)", "(2)(b)", "(2)(c)", "(2)(dd)", "(2)(ddd)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)"]),
    ("27", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(ba)", "(2)(bb)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2A)", "(3)"]),
    ("28", ["", "(ii)", "(ii)(iii)", "(ii)(iv)", "(ii)(v)", "(ii)(vi)"])]


/-- Khadi and Village Industries Commission Act, 1956: every section's subdivision paths. Source: India Code the-khadi-and-village-industries-commission-act-1956. -/
def index : ActIndex := {
  id := "khadi-and-village-industries-commission-act-1956", title := "Khadi and Village Industries Commission Act, 1956",
  sections := s1}

theorem section_count : index.sections.length = 34 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.KhadiAndVillageIndustriesCommissionAct1956
