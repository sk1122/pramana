import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PreventionOfBlackmarketingAndMaintenanceOfSuppliesOfEssentialCommoditiesAct1980
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)"]),
    ("3", ["(1)", "(1)(a)", "(1)(a)(i)", "(2)", "(2)(a)", "(2)(b)", "(3)", "(4)"]),
    ("4", [""]),
    ("5", ["", "(a)"]),
    ("6", ["", "(a)"]),
    ("7", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("8", ["(1)", "(2)"]),
    ("9", ["(1)", "(2)", "(3)"]),
    ("10", [""]),
    ("11", ["(1)", "(2)", "(3)", "(4)"]),
    ("12", ["(1)", "(2)"]),
    ("13", [""]),
    ("14", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("15", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("16", [""]),
    ("17", ["(1)", "(2)"])]


/-- Prevention of Blackmarketing and Maintenance of Supplies of Essential Commodities Act, 1980: every section's subdivision paths. Source: India Code the-prevention-of-blackmarketing-and-maintenance-of-supplies-of-essential-commodities-act-1980. -/
def index : ActIndex := {
  id := "prevention-of-blackmarketing-and-maintenance-of-supplies-of-essential-commodities-act-1980", title := "Prevention of Blackmarketing and Maintenance of Supplies of Essential Commodities Act, 1980",
  sections := s1}

theorem section_count : index.sections.length = 17 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PreventionOfBlackmarketingAndMaintenanceOfSuppliesOfEssentialCommoditiesAct1980
