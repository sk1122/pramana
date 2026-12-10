import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CigarettesAndOtherTobaccoProductsProhibitionOfAdvertisementAndRegulationOfTradeAndCommerceProductionSupplyAndDistributionAct2003
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", [""]),
    ("3", ["", "(a)", "(b)", "(b)(i)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(k)(i)", "(k)(ii)", "(l)", "(m)", "(n)", "(o)", "(p)"]),
    ("4", [""]),
    ("5", ["(1)", "(2)", "(2)(a)", "(2)(a)#2", "(2)(b)", "(3)", "(3)(a)"]),
    ("6", ["", "(a)"]),
    ("7", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("8", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)"]),
    ("9", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(2)"]),
    ("10", [""]),
    ("11", [""]),
    ("12", ["(1)", "(1)(a)", "(2)", "(2)(i)", "(2)(ii)", "(2)(i)#2", "(2)(ii)#2", "(2)(i)#3", "(2)(ii)#3"]),
    ("13", ["(1)", "(1)(a)", "(2)"]),
    ("14", [""]),
    ("15", ["(1)", "(2)"]),
    ("16", [""]),
    ("17", ["", "(a)"]),
    ("18", ["(1)", "(2)"]),
    ("19", ["(1)", "(2)", "(3)"]),
    ("20", ["(1)", "(2)"]),
    ("21", ["(1)", "(2)"]),
    ("22", ["", "(a)"]),
    ("23", [""]),
    ("24", ["(1)", "(2)"]),
    ("25", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("26", ["(1)", "(2)", "(2)(a)"]),
    ("27", [""]),
    ("28", ["(1)", "(2)"]),
    ("29", [""]),
    ("30", [""]),
    ("31", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(3)"]),
    ("32", [""]),
    ("33", ["(1)", "(2)"])]


/-- Cigarettes and Other Tobacco Products Prohibition of Advertisement and Regulation of Trade and Commerce Production Supply and Distribution Act, 2003: every section's subdivision paths. Source: India Code the-cigarettes-and-other-tobacco-products-prohibition-of-advertisement-and-regulation-of-trade-and-commerce-production-supply-and-distribution-act-2003. -/
def index : ActIndex := {
  id := "cigarettes-and-other-tobacco-products-prohibition-of-advertisement-and-regulation-of-trade-and-commerce-production-supply-and-distribution-act-2003", title := "Cigarettes and Other Tobacco Products Prohibition of Advertisement and Regulation of Trade and Commerce Production Supply and Distribution Act, 2003",
  sections := s1}

theorem section_count : index.sections.length = 33 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CigarettesAndOtherTobaccoProductsProhibitionOfAdvertisementAndRegulationOfTradeAndCommerceProductionSupplyAndDistributionAct2003
