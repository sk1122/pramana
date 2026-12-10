import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.TransgenderPersonsProtectionOfRightsAct2019

namespace IndiaLaw.Corpus.R.TransgenderPersonsProtectionOfRightsAct2019
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.TransgenderPersonsProtectionOfRightsAct2019.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"transgender-persons-protection-of-rights-act-2019", "22", "(2)(d)"⟩, ⟨"transgender-persons-protection-of-rights-act-2019", "8", "(2)"⟩, "sub-section (2) of section 8"⟩,
  ⟨⟨"transgender-persons-protection-of-rights-act-2019", "22", "(2)(g)"⟩, ⟨"transgender-persons-protection-of-rights-act-2019", "17", "(e)"⟩, "clause (e) of section 17"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.TransgenderPersonsProtectionOfRightsAct2019
