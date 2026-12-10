import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.MultimodalTransportationOfGoodsAct1993
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(f)(i)", "(f)(ii)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(la)", "(m)", "(m)(i)", "(m)(ii)", "(n)", "(n)(i)", "(o)", "(p)", "(q)", "(r)", "(s)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(a)(i)", "(3)(a)(ii)", "(3)(b)", "(4)", "(5)", "(6)"]),
    ("5", ["", "(a)"]),
    ("6", ["(1)", "(2)", "(3)", "(4)"]),
    ("7", ["(1)", "(2)"]),
    ("8", ["(1)", "(2)"]),
    ("9", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)", "(n)"]),
    ("10", ["(1)", "(2)"]),
    ("11", ["", "(a)"]),
    ("12", ["(1)", "(2)", "(3)"]),
    ("13", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("14", ["(1)", "(2)"]),
    ("15", [""]),
    ("16", [""]),
    ("17", ["(1)", "(2)"]),
    ("18", [""]),
    ("19", [""]),
    ("20", ["(1)", "(2)"]),
    ("20A", [""]),
    ("21", ["(1)", "(2)", "(2)(a)"]),
    ("22", ["(1)", "(2)"]),
    ("23", [""]),
    ("24", ["", "(a)"]),
    ("25", ["", "(a)"]),
    ("26", ["(1)", "(2)"]),
    ("27", [""]),
    ("28", [""]),
    ("29", [""]),
    ("30", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(3)"]),
    ("31", [""]),
    ("32", ["(1)", "(2)"])]


/-- Multimodal Transportation of Goods Act, 1993: every section's subdivision paths. Source: India Code the-multimodal-transportation-of-goods-act-1993. -/
def index : ActIndex := {
  id := "multimodal-transportation-of-goods-act-1993", title := "Multimodal Transportation of Goods Act, 1993",
  sections := s1}

theorem section_count : index.sections.length = 33 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.MultimodalTransportationOfGoodsAct1993
