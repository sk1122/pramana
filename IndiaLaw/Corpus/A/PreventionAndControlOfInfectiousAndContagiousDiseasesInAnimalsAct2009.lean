import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PreventionAndControlOfInfectiousAndContagiousDiseasesInAnimalsAct2009
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(aa)", "(aa)(i)", "(aa)(ii)", "(aa)(iii)", "(ab)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(ga)", "(h)", "(i)", "(j)", "(k)", "(ka)", "(l)", "(m)", "(n)", "(oa)", "(ob)", "(p)", "(q)", "(r)"]),
    ("3", ["", "(a)"]),
    ("4", ["(1)", "(2)", "(3)", "(4)"]),
    ("5", ["(1)", "(2)", "(3)"]),
    ("6", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)"]),
    ("7", ["(1)", "(2)", "(3)", "(3)(a)"]),
    ("8", ["(1)", "(2)", "(3)", "(4)"]),
    ("9", [""]),
    ("10", ["(1)", "(2)", "(3)", "(4)"]),
    ("11", ["", "(a)", "(b)"]),
    ("12", [""]),
    ("13", [""]),
    ("14", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)", "(4)"]),
    ("15", ["(1)", "(2)"]),
    ("16", [""]),
    ("17", [""]),
    ("18", ["(1)", "(2)"]),
    ("19", [""]),
    ("20", [""]),
    ("21", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)"]),
    ("22", [""]),
    ("23", ["(1)", "(1)(a)", "(2)", "(3)", "(4)"]),
    ("24", ["(1)", "(2)"]),
    ("25", [""]),
    ("26", [""]),
    ("27", ["(1)", "(2)"]),
    ("28", [""]),
    ("29", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)"]),
    ("30", ["", "(a)", "(b)"]),
    ("31", ["", "(a)"]),
    ("32", [""]),
    ("33", ["(1)", "(1)(a)", "(2)", "(3)", "(3)(a)", "(4)"]),
    ("33A", [""]),
    ("33B", ["(1)", "(2)", "(3)", "(4)"]),
    ("33C", [""]),
    ("33D", ["(1)", "(2)"]),
    ("34", ["(1)", "(2)", "(2)(a)"]),
    ("35", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(2)(a)", "(3)"]),
    ("36", [""]),
    ("37", [""]),
    ("38", ["(1)", "(2)"]),
    ("39", [""]),
    ("40", [""]),
    ("41", ["(1)", "(2)"]),
    ("42", ["(1)", "(2)", "(2)(a)", "(2)(aa)", "(2)(ab)", "(2)(ac)", "(2)(b)", "(2)(c)", "(2)(ca)", "(2)(cb)", "(2)(cc)", "(2)(d)"]),
    ("43", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("44", ["(1)", "(2)"]),
    ("45", ["", "(i)", "(ii)", "(ii)(a)", "(ii)(b)", "(ii)(c)", "(i)#2", "(ii)#2", "(iv)", "(iv)(v)", "(iv)(vi)", "(iv)(viii)"])]


/-- Prevention and Control of Infectious and Contagious Diseases in Animals Act, 2009: every section's subdivision paths. Source: India Code the-prevention-and-control-of-infectious-and-contagious-diseases-in-animals-act-2009. -/
def index : ActIndex := {
  id := "prevention-and-control-of-infectious-and-contagious-diseases-in-animals-act-2009", title := "Prevention and Control of Infectious and Contagious Diseases in Animals Act, 2009",
  sections := s1}

theorem section_count : index.sections.length = 49 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PreventionAndControlOfInfectiousAndContagiousDiseasesInAnimalsAct2009
