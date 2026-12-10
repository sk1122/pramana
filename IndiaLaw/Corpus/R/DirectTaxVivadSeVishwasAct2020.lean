import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.DirectTaxVivadSeVishwasAct2020

namespace IndiaLaw.Corpus.R.DirectTaxVivadSeVishwasAct2020
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.DirectTaxVivadSeVishwasAct2020.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"direct-tax-vivad-se-vishwas-act-2020", "2", "(1)(iv)"⟩, ⟨"direct-tax-vivad-se-vishwas-act-2020", "2", "(13)"⟩, "sub-section (13) of that section"⟩,
  ⟨⟨"direct-tax-vivad-se-vishwas-act-2020", "2", "(1)(j)"⟩, ⟨"direct-tax-vivad-se-vishwas-act-2020", "2", "(13)"⟩, "sub-section (13) of that section"⟩,
  ⟨⟨"direct-tax-vivad-se-vishwas-act-2020", "9", "(b)(i)"⟩, ⟨"direct-tax-vivad-se-vishwas-act-2020", "9", "(3)"⟩, "sub-section (3) of section 9"⟩,
  ⟨⟨"direct-tax-vivad-se-vishwas-act-2020", "9", "(b)(i)"⟩, ⟨"direct-tax-vivad-se-vishwas-act-2020", "9", "(2)"⟩, "sub-section (2) of section 9"⟩,
  ⟨⟨"direct-tax-vivad-se-vishwas-act-2020", "9", "(b)(i)"⟩, ⟨"direct-tax-vivad-se-vishwas-act-2020", "12A", ""⟩, "sub-section (6) of section 12A"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.DirectTaxVivadSeVishwasAct2020
