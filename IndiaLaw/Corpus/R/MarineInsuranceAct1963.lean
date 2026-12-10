import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.MarineInsuranceAct1963
import IndiaLaw.Corpus.A.TransferOfPropertyAct1882

namespace IndiaLaw.Corpus.R.MarineInsuranceAct1963
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.MarineInsuranceAct1963.index, IndiaLaw.Corpus.A.TransferOfPropertyAct1882.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"marine-insurance-act-1963", "90", ""⟩, ⟨"transfer-of-property-act-1882", "6", "(e)"⟩, "clause (e) of section 6 of the Transfer of Property Act, 1882"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.MarineInsuranceAct1963
