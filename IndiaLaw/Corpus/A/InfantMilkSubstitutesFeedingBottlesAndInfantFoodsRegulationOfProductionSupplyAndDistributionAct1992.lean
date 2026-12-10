import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.InfantMilkSubstitutesFeedingBottlesAndInfantFoodsRegulationOfProductionSupplyAndDistributionAct1992
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(2)"]),
    ("3", ["", "(a)"]),
    ("4", ["", "(a)"]),
    ("5", ["", "(a)", "(b)"]),
    ("6", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(2)", "(2)(a)"]),
    ("7", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(fa)", "(1)(g)", "(2)"]),
    ("8", ["(1)", "(1)(a)", "(2)", "(3)", "(4)", "(5)"]),
    ("9", ["(1)", "(2)"]),
    ("10", ["(1)", "(2)"]),
    ("11", ["(1)", "(2)"]),
    ("12", ["(1)", "(2)"]),
    ("13", ["(1)", "(2)"]),
    ("14", [""]),
    ("15", ["(1)", "(2)"]),
    ("16", [""]),
    ("17", ["", "(a)", "(b)"]),
    ("18", ["(1)", "(2)"]),
    ("19", ["(1)", "(2)", "(3)"]),
    ("20", ["(1)", "(2)"]),
    ("21", ["(1)", "(1)(a)", "(2)"]),
    ("22", ["(1)", "(2)", "(2)(a)"]),
    ("23", ["", "(a)", "(b)"]),
    ("24", [""]),
    ("25", [""]),
    ("26", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(3)"])]


/-- Infant Milk Substitutes Feeding Bottles and Infant Foods Regulation of Production Supply and Distribution Act, 1992: every section's subdivision paths. Source: India Code the-infant-milk-substitutes-feeding-bottles-and-infant-foods-regulation-of-production-supply-and-distribution-act-1992. -/
def index : ActIndex := {
  id := "infant-milk-substitutes-feeding-bottles-and-infant-foods-regulation-of-production-supply-and-distribution-act-1992", title := "Infant Milk Substitutes Feeding Bottles and Infant Foods Regulation of Production Supply and Distribution Act, 1992",
  sections := s1}

theorem section_count : index.sections.length = 26 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["2"] := by decide +kernel

end IndiaLaw.Corpus.A.InfantMilkSubstitutesFeedingBottlesAndInfantFoodsRegulationOfProductionSupplyAndDistributionAct1992
