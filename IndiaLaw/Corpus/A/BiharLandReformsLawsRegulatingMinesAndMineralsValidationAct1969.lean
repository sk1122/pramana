import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.BiharLandReformsLawsRegulatingMinesAndMineralsValidationAct1969
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["(1)", "(2)", "(3)", "(3)(b)", "(3)(c)"])]


/-- Bihar Land Reforms Laws Regulating Mines and Minerals Validation Act, 1969: every section's subdivision paths. Source: India Code the-bihar-land-reforms-laws-regulating-mines-and-minerals-validation-act-1969. -/
def index : ActIndex := {
  id := "bihar-land-reforms-laws-regulating-mines-and-minerals-validation-act-1969", title := "Bihar Land Reforms Laws Regulating Mines and Minerals Validation Act, 1969",
  sections := s1}

theorem section_count : index.sections.length = 2 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.BiharLandReformsLawsRegulatingMinesAndMineralsValidationAct1969
