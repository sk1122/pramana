import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.TobaccoDutyTownOfBombayAct1857
open IndiaLaw.Corpus


/-- Tobacco Duty Town of Bombay Act, 1857: every section's subdivision paths. Source: India Code tobacco-duty-town-of-bombay-act-1857. -/
def index : ActIndex := {
  id := "tobacco-duty-town-of-bombay-act-1857", title := "Tobacco Duty Town of Bombay Act, 1857",
  sections := []}

theorem section_count : index.sections.length = 0 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.TobaccoDutyTownOfBombayAct1857
