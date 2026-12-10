import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ManipurVillageAuthoritiesInHillAreasAct1956
open IndiaLaw.Corpus


/-- Manipur Village Authorities in Hill Areas Act, 1956: every section's subdivision paths. Source: India Code the-manipur-village-authorities-in-hill-areas-act-1956. -/
def index : ActIndex := {
  id := "manipur-village-authorities-in-hill-areas-act-1956", title := "Manipur Village Authorities in Hill Areas Act, 1956",
  sections := []}

theorem section_count : index.sections.length = 0 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ManipurVillageAuthoritiesInHillAreasAct1956
