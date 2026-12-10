import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.Bnss
import IndiaLaw.Corpus.A.CoastalShippingAct2025
import IndiaLaw.Corpus.A.CustomsAct1962
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.InlandWaterwaysAuthorityOfIndiaAct1985

namespace IndiaLaw.Corpus.R.CoastalShippingAct2025
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.Bnss.index, IndiaLaw.Corpus.A.CoastalShippingAct2025.index, IndiaLaw.Corpus.A.CustomsAct1962.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.InlandWaterwaysAuthorityOfIndiaAct1985.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"coastal-shipping-act-2025", "16", ""⟩, ⟨"coastal-shipping-act-2025", "5", "(4)(b)"⟩, "clause (b) of sub-section (4) of section 5"⟩,
  ⟨⟨"coastal-shipping-act-2025", "39", "(2)(f)"⟩, ⟨"coastal-shipping-act-2025", "8", "(2)(h)"⟩, "clause (h) of sub-section (2) of section 8"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.CoastalShippingAct2025
