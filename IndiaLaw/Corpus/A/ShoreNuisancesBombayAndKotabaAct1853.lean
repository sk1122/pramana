import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ShoreNuisancesBombayAndKotabaAct1853
open IndiaLaw.Corpus


/-- Shore Nuisances Bombay and Kotaba Act, 1853: every section's subdivision paths. Source: India Code the-shore-nuisances-bombay-and-kotaba-act-1853. -/
def index : ActIndex := {
  id := "shore-nuisances-bombay-and-kotaba-act-1853", title := "Shore Nuisances Bombay and Kotaba Act, 1853",
  sections := []}

theorem section_count : index.sections.length = 0 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ShoreNuisancesBombayAndKotabaAct1853
