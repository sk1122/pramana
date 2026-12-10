import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.Bns
import IndiaLaw.Corpus.A.CustomsAct1962
import IndiaLaw.Corpus.A.MarineProductsExportDevelopmentAuthorityAct1972

namespace IndiaLaw.Corpus.R.MarineProductsExportDevelopmentAuthorityAct1972
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.Bns.index, IndiaLaw.Corpus.A.CustomsAct1962.index, IndiaLaw.Corpus.A.MarineProductsExportDevelopmentAuthorityAct1972.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"marine-products-export-development-authority-act-1972", "25", ""⟩, ⟨"marine-products-export-development-authority-act-1972", "24", ""⟩, "sections 20, 23 and 24"⟩,
  ⟨⟨"marine-products-export-development-authority-act-1972", "25A", "(1)"⟩, ⟨"marine-products-export-development-authority-act-1972", "24", ""⟩, "section 23, section 24 and section 25"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 2 := by decide +kernel

end IndiaLaw.Corpus.R.MarineProductsExportDevelopmentAuthorityAct1972
