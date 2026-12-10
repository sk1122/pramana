import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.InsolvencyAndBankruptcyCode2016
import IndiaLaw.Corpus.A.SickIndustrialCompaniesSpecialProvisionsRepealAct2003

namespace IndiaLaw.Corpus.R.SickIndustrialCompaniesSpecialProvisionsRepealAct2003
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.InsolvencyAndBankruptcyCode2016.index, IndiaLaw.Corpus.A.SickIndustrialCompaniesSpecialProvisionsRepealAct2003.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"sick-industrial-companies-special-provisions-repeal-act-2003", "4", "(f)"⟩, ⟨"sick-industrial-companies-special-provisions-repeal-act-2003", "4", "(c)"⟩, "clause (c)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.SickIndustrialCompaniesSpecialProvisionsRepealAct2003
