import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.TransferOfPropertyAct1882
import IndiaLaw.Corpus.A.WarehousingDevelopmentAndRegulationAct2007

namespace IndiaLaw.Corpus.R.WarehousingDevelopmentAndRegulationAct2007
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.TransferOfPropertyAct1882.index, IndiaLaw.Corpus.A.WarehousingDevelopmentAndRegulationAct2007.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"warehousing-development-and-regulation-act-2007", "27", "(2)"⟩, ⟨"warehousing-development-and-regulation-act-2007", "27", "(1)(d)"⟩, "clause (d) or clause (e) of sub-section (1)"⟩,
  ⟨⟨"warehousing-development-and-regulation-act-2007", "27", "(2)"⟩, ⟨"warehousing-development-and-regulation-act-2007", "27", "(1)(e)"⟩, "clause (d) or clause (e) of sub-section (1)"⟩,
  ⟨⟨"warehousing-development-and-regulation-act-2007", "41", "(2)(b)"⟩, ⟨"warehousing-development-and-regulation-act-2007", "41", "(1)(c)"⟩, "clause (c) of sub-section (1)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.WarehousingDevelopmentAndRegulationAct2007
