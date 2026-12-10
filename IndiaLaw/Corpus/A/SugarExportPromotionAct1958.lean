import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.SugarExportPromotionAct1958
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(e)(i)", "(e)(ii)", "(f)", "(g)"]),
    ("3", ["(1)", "(2)"]),
    ("4", ["(1)", "(1)(a)", "(2)"]),
    ("5", [""]),
    ("6", ["(1)", "(2)"]),
    ("7", ["(1)", "(2)", "(3)", "(4)"]),
    ("8", ["(1)", "(2)"]),
    ("9", ["(1)", "(2)", "(3)", "(4)"]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", ["(1)", "(2)", "(2)(a)", "(2)(c)", "(2)(d)", "(2)(e)", "(3)", "(4)"])]


/-- Sugar Export Promotion Act, 1958: every section's subdivision paths. Source: India Code the-sugar-export-promotion-act-1958. -/
def index : ActIndex := {
  id := "sugar-export-promotion-act-1958", title := "Sugar Export Promotion Act, 1958",
  sections := s1}

theorem section_count : index.sections.length = 13 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.SugarExportPromotionAct1958
