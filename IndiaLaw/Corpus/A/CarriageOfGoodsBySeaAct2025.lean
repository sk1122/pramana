import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CarriageOfGoodsBySeaAct2025
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)", "(1)(a)", "(1)(b)"]),
    ("3", [""]),
    ("4", [""]),
    ("5", [""]),
    ("6", ["", "(a)", "(b)"]),
    ("7", ["", "(a)"]),
    ("8", [""]),
    ("9", ["(1)", "(2)"]),
    ("10", [""]),
    ("11", ["(1)", "(2)"]),
    ("12", ["(1)", "(2)", "(2)(a)", "(3)", "(4)", "(4)(a)", "(4)(b)", "(4)(c)", "(4)(d)", "(4)(e)", "(1)#2", "(1)(a)", "(1)(b)", "(2)#2", "(3)#2", "(3)(a)", "(3)(b)", "(3)(c)", "(4)#2", "(5)", "(7)", "(8)", "(9)", "(1)#3", "(2)#3", "(2)(a)#2", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(2)(m)", "(2)(n)", "(2)(o)", "(2)(p)", "(2)(q)", "(3)#3", "(4)#3", "(4)(a)#2", "(4)(b)#2", "(4)(c)#2", "(4)(d)#2", "(4)(e)#2"])]


/-- Carriage of Goods by Sea Act, 2025: every section's subdivision paths. Source: India Code the-carriage-of-goods-by-sea-act-2025. -/
def index : ActIndex := {
  id := "carriage-of-goods-by-sea-act-2025", title := "Carriage of Goods by Sea Act, 2025",
  sections := s1}

theorem section_count : index.sections.length = 12 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["12"] := by decide +kernel

end IndiaLaw.Corpus.A.CarriageOfGoodsBySeaAct2025
