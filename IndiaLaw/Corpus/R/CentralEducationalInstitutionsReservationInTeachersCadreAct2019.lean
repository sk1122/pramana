import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CentralEducationalInstitutionsReservationInTeachersCadreAct2019
import IndiaLaw.Corpus.A.UniversityGrantsCommissionAct1956

namespace IndiaLaw.Corpus.R.CentralEducationalInstitutionsReservationInTeachersCadreAct2019
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CentralEducationalInstitutionsReservationInTeachersCadreAct2019.index, IndiaLaw.Corpus.A.UniversityGrantsCommissionAct1956.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"central-educational-institutions-reservation-in-teachers-cadre-act-2019", "6", "(2)"⟩, ⟨"central-educational-institutions-reservation-in-teachers-cadre-act-2019", "6", "(c)"⟩, "clause (c) of clause 6"⟩,
  ⟨⟨"central-educational-institutions-reservation-in-teachers-cadre-act-2019", "6", "(2)"⟩, ⟨"central-educational-institutions-reservation-in-teachers-cadre-act-2019", "6", "(8)(a)"⟩, "sub-clause (a) of clause 8"⟩,
  ⟨⟨"central-educational-institutions-reservation-in-teachers-cadre-act-2019", "7", "(ii)"⟩, ⟨"central-educational-institutions-reservation-in-teachers-cadre-act-2019", "7", "(3)"⟩, "clause 3"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.CentralEducationalInstitutionsReservationInTeachersCadreAct2019
