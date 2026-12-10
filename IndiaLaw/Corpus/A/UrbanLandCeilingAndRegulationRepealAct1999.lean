import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.UrbanLandCeilingAndRegulationRepealAct1999
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", [""]),
    ("3", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(2)(a)"]),
    ("4", [""]),
    ("5", ["(1)", "(2)"])]


/-- Urban Land Ceiling and Regulation Repeal Act, 1999: every section's subdivision paths. Source: India Code the-urban-land-ceiling-and-regulation-repeal-act-1999. -/
def index : ActIndex := {
  id := "urban-land-ceiling-and-regulation-repeal-act-1999", title := "Urban Land Ceiling and Regulation Repeal Act, 1999",
  sections := s1}

theorem section_count : index.sections.length = 5 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.UrbanLandCeilingAndRegulationRepealAct1999
