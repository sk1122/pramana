import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.JutePackagingMaterialsCompulsoryUseInPackingCommoditiesAct1987
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(a)(i)", "(a)(ii)", "(b)", "(c)", "(d)", "(e)"]),
    ("3", ["(1)", "(2)"]),
    ("4", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)"]),
    ("5", [""]),
    ("6", ["", "(a)", "(b)"]),
    ("7", [""]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", [""]),
    ("10", [""]),
    ("11", ["(1)", "(2)", "(2)(a)"]),
    ("12", [""]),
    ("13", ["", "(a)"]),
    ("14", [""]),
    ("15", [""]),
    ("16", ["(1)", "(2)"]),
    ("17", ["(1)", "(2)"])]


/-- Jute Packaging Materials Compulsory Use in Packing Commodities Act, 1987: every section's subdivision paths. Source: India Code the-jute-packaging-materials-compulsory-use-in-packing-commodities-act-1987. -/
def index : ActIndex := {
  id := "jute-packaging-materials-compulsory-use-in-packing-commodities-act-1987", title := "Jute Packaging Materials Compulsory Use in Packing Commodities Act, 1987",
  sections := s1}

theorem section_count : index.sections.length = 17 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.JutePackagingMaterialsCompulsoryUseInPackingCommoditiesAct1987
