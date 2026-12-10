import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CharteredAccountantsAct1949
import IndiaLaw.Corpus.A.CustomsAct1962
import IndiaLaw.Corpus.A.NationalTaxTribunalAct2005

namespace IndiaLaw.Corpus.R.NationalTaxTribunalAct2005
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CharteredAccountantsAct1949.index, IndiaLaw.Corpus.A.CustomsAct1962.index, IndiaLaw.Corpus.A.NationalTaxTribunalAct2005.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"national-tax-tribunal-act-2005", "28", "(2)(c)"⟩, ⟨"national-tax-tribunal-act-2005", "15", "(2)(c)"⟩, "clause (c) of sub-section (2) of section 15"⟩,
  ⟨⟨"national-tax-tribunal-act-2005", "28", "(2)(d)"⟩, ⟨"national-tax-tribunal-act-2005", "16", "(3)(f)"⟩, "clause (f) of sub-section (3) of section 16"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.NationalTaxTribunalAct2005
