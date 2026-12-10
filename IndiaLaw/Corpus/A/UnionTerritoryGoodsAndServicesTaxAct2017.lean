import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.UnionTerritoryGoodsAndServicesTaxAct2017
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)", "(8)(i)", "(8)(ii)", "(8)(iii)", "(8)(iv)", "(8)(v)", "(9)"]),
    ("3", [""]),
    ("4", [""]),
    ("5", ["(1)", "(2)", "(3)", "(4)"]),
    ("6", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)"]),
    ("7", ["(1)", "(2)", "(2)#2", "(4)", "(5)"]),
    ("8", ["(1)", "(2)", "(3)", "(4)"]),
    ("8A", ["", "(a)", "(a)(i)"]),
    ("9", ["", "(a)", "(b)"]),
    ("9A", [""]),
    ("9B", [""]),
    ("10", [""]),
    ("11", ["(1)", "(2)"]),
    ("12", ["(1)", "(2)"]),
    ("13", ["(1)", "(2)"]),
    ("14", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("15", ["(1)", "(2)", "(2)(i)", "(3)"]),
    ("16", ["(1)", "(2)", "(2)(i)"]),
    ("17", ["(1)", "(2)", "(3)"]),
    ("18", ["(1)", "(1)(i)", "(2)", "(3)", "(3)(i)", "(3)(ii)", "(3)(iii)", "(4)", "(4)(a)", "(5)", "(6)", "(6)(i)", "(6)(ii)", "(6)(iii)", "(6)(iv)", "(7)"]),
    ("19", ["(1)", "(2)", "(3)", "(4)"]),
    ("20", ["(1)", "(3)", "(4)", "(9)", "(11)", "(12)"]),
    ("21", ["", "(i)", "(ii)", "(iii)", "(iv)", "(v)", "(vi)", "(vii)", "(viii)", "(ix)", "(x)", "(xi)", "(xii)", "(xiii)", "(xiv)", "(xv)", "(xvi)", "(xvii)", "(xix)", "(xix)(xx)", "(xix)(xxi)", "(xix)(xxii)", "(xix)(xxiv)", "(xix)(xxv)", "(xix)(xxvi)", "(a)", "(b)", "(b)(i)", "(b)(ii)", "(b)(iii)", "(b)(iv)", "(b)(v)", "(b)(vi)", "(b)(vii)"]),
    ("22", ["(1)", "(2)", "(3)", "(4)"]),
    ("23", [""]),
    ("24", [""]),
    ("25", [""]),
    ("26", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(a)#2", "(2)(b)#2", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)"])]


/-- Union Territory Goods and Services Tax Act, 2017: every section's subdivision paths. Source: India Code the-union-territory-goods-and-services-tax-act-2017. -/
def index : ActIndex := {
  id := "union-territory-goods-and-services-tax-act-2017", title := "Union Territory Goods and Services Tax Act, 2017",
  sections := s1}

theorem section_count : index.sections.length = 29 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["7", "20"] := by decide +kernel

end IndiaLaw.Corpus.A.UnionTerritoryGoodsAndServicesTaxAct2017
