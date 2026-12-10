import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CoalBearingAreasAcquisitionAndDevelopmentAct1957

namespace IndiaLaw.Corpus.R.CoalBearingAreasAcquisitionAndDevelopmentAct1957
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CoalBearingAreasAcquisitionAndDevelopmentAct1957.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"coal-bearing-areas-acquisition-and-development-act-1957", "13", "(4)"⟩, ⟨"coal-bearing-areas-acquisition-and-development-act-1957", "5", "(b)"⟩, "clause (b) of section 5"⟩,
  ⟨⟨"coal-bearing-areas-acquisition-and-development-act-1957", "28", "(3A)"⟩, ⟨"coal-bearing-areas-acquisition-and-development-act-1957", "5A", ""⟩, "section 5A thereof"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.CoalBearingAreasAcquisitionAndDevelopmentAct1957
