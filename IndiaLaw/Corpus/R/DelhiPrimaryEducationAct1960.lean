import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.DelhiMunicipalCorporationAct1957
import IndiaLaw.Corpus.A.DelhiPrimaryEducationAct1960

namespace IndiaLaw.Corpus.R.DelhiPrimaryEducationAct1960
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.DelhiMunicipalCorporationAct1957.index, IndiaLaw.Corpus.A.DelhiPrimaryEducationAct1960.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"delhi-primary-education-act-1960", "9", ""⟩, ⟨"delhi-primary-education-act-1960", "10", ""⟩, "section 10"⟩,
  ⟨⟨"delhi-primary-education-act-1960", "11", ""⟩, ⟨"delhi-primary-education-act-1960", "10", ""⟩, "clause (e) of section 10"⟩,
  ⟨⟨"delhi-primary-education-act-1960", "13", "(1)"⟩, ⟨"delhi-primary-education-act-1960", "10", ""⟩, "section 10"⟩,
  ⟨⟨"delhi-primary-education-act-1960", "13", "(2)"⟩, ⟨"delhi-primary-education-act-1960", "10", ""⟩, "section 10"⟩,
  ⟨⟨"delhi-primary-education-act-1960", "15", "(2)"⟩, ⟨"delhi-primary-education-act-1960", "2", "(b)(ii)"⟩, "sub-clause (ii) of clause (b) of section 2"⟩,
  ⟨⟨"delhi-primary-education-act-1960", "25", "(2)(f)"⟩, ⟨"delhi-primary-education-act-1960", "10", ""⟩, "section 10"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 5 := by decide +kernel

end IndiaLaw.Corpus.R.DelhiPrimaryEducationAct1960
