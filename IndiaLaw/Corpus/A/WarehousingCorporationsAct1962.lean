import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.WarehousingCorporationsAct1962
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("8", ["(i)"]),
    ("9", ["(a)", "(1)", "(2)"]),
    ("11", ["(a)", "(b)", "(c)", "(d)", "(e)", "(ea)"]),
    ("12", ["(a)", "(b)", "(2)", "(3)", "(1)", "(2)#2", "(3)#2", "(4)", "(5)", "(6)"]),
    ("14", ["(a)", "(2)", "(2)(a)"]),
    ("16", ["(a)", "(b)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)"]),
    ("17", ["(a)", "(2)", "(2)(a)", "(2)(b)", "(1)", "(2)#2", "(3)", "(4)", "(1)#2", "(2)#3", "(1)#3", "(1)(a)", "(1)(b)", "(2)#4", "(3)#2", "(3)(a)", "(4)#2", "(5)", "(6)", "(7)"]),
    ("21", ["(i)"]),
    ("22", ["(a)", "(1)", "(2)"]),
    ("24", ["(a)", "(b)", "(c)", "(d)", "(da)"]),
    ("25", ["(a)", "(b)", "(2)", "(3)", "(1)", "(2)#2", "(2)(a)", "(2)(b)", "(3)#2", "(1)#2", "(2)#3", "(2)(i)", "(3)#3", "(4)", "(1)#3", "(2)#4", "(1)#4", "(2)#5", "(3)#4", "(4)#2", "(5)", "(5)(a)", "(6)", "(7)", "(8)", "(9)", "(10)", "(11)", "(1)#5", "(2)#6", "(1)#6", "(2)#7", "(2)(a)#2", "(2)(b)#2", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)#2", "(2)(j)", "(3)#5", "(1)#7", "(2)#8", "(2)(a)#3", "(2)(b)#3", "(2)(c)#2", "(2)(d)#2", "(2)(e)#2", "(2)(f)#2", "(3)#6", "(1)#8", "(2)#9", "(2)(a)#4", "(2)(b)#4", "(2)(c)#3", "(2)(d)#3", "(2)(e)#3", "(2)(f)#3", "(2)(g)#2"])]


/-- Warehousing Corporations Act, 1962: every section's subdivision paths. Source: India Code the-warehousing-corporations-act-1962. -/
def index : ActIndex := {
  id := "warehousing-corporations-act-1962", title := "Warehousing Corporations Act, 1962",
  sections := s1}

theorem section_count : index.sections.length = 11 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["12", "14", "16", "17", "25"] := by decide +kernel

end IndiaLaw.Corpus.A.WarehousingCorporationsAct1962
