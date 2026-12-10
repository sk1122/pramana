import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AllIndiaInstitutesOfMedicalScienceAct1956

namespace IndiaLaw.Corpus.R.AllIndiaInstitutesOfMedicalScienceAct1956
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AllIndiaInstitutesOfMedicalScienceAct1956.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"all-india-institutes-of-medical-science-act-1956", "6", "(1)"⟩, ⟨"all-india-institutes-of-medical-science-act-1956", "4", "(g)"⟩, "clause (g) of section 4"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.AllIndiaInstitutesOfMedicalScienceAct1956
