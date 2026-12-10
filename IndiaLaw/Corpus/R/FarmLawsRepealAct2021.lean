import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.EssentialCommoditiesAct1955
import IndiaLaw.Corpus.A.FarmLawsRepealAct2021

namespace IndiaLaw.Corpus.R.FarmLawsRepealAct2021
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.EssentialCommoditiesAct1955.index, IndiaLaw.Corpus.A.FarmLawsRepealAct2021.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"farm-laws-repeal-act-2021", "3", ""⟩, ⟨"essential-commodities-act-1955", "3", ""⟩, "section 3 of the Essential Commodities Act, 1955"⟩,
  ⟨⟨"farm-laws-repeal-act-2021", "3", "(c)"⟩, ⟨"essential-commodities-act-1955", "3", ""⟩, "sub-section (1A) of section 3 of the Essential Commodities Act, 1955"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 2 := by decide +kernel

end IndiaLaw.Corpus.R.FarmLawsRepealAct2021
