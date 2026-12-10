import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.NationalCoOperativeDevelopmentCorporationAct1962
import IndiaLaw.Corpus.A.WarehousingCorporationsAct1962

namespace IndiaLaw.Corpus.R.NationalCoOperativeDevelopmentCorporationAct1962
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.NationalCoOperativeDevelopmentCorporationAct1962.index, IndiaLaw.Corpus.A.WarehousingCorporationsAct1962.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"national-co-operative-development-corporation-act-1962", "2", "(b)"⟩, ⟨"warehousing-corporations-act-1962", "3", ""⟩, "sub-section (1) of section 3 of the Warehousing Corporations Act, 1962"⟩,
  ⟨⟨"national-co-operative-development-corporation-act-1962", "7", "(1)"⟩, ⟨"national-co-operative-development-corporation-act-1962", "7", "(2)"⟩, "sub-sections (2) and (3)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.NationalCoOperativeDevelopmentCorporationAct1962
