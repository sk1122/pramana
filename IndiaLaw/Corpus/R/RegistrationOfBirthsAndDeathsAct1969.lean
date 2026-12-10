import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.Bnss
import IndiaLaw.Corpus.A.DisasterManagementAct2005
import IndiaLaw.Corpus.A.RegistrationOfBirthsAndDeathsAct1969

namespace IndiaLaw.Corpus.R.RegistrationOfBirthsAndDeathsAct1969
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.Bnss.index, IndiaLaw.Corpus.A.DisasterManagementAct2005.index, IndiaLaw.Corpus.A.RegistrationOfBirthsAndDeathsAct1969.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"registration-of-births-and-deaths-act-1969", "30", "(2)(ga)"⟩, ⟨"registration-of-births-and-deaths-act-1969", "17", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 17"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.RegistrationOfBirthsAndDeathsAct1969
