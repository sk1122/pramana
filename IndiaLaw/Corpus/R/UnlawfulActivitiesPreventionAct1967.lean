import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.DelhiSpecialPoliceEstablishmentAct1946
import IndiaLaw.Corpus.A.NationalInvestigationAgencyAct2008
import IndiaLaw.Corpus.A.UnlawfulActivitiesPreventionAct1967

namespace IndiaLaw.Corpus.R.UnlawfulActivitiesPreventionAct1967
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.DelhiSpecialPoliceEstablishmentAct1946.index, IndiaLaw.Corpus.A.NationalInvestigationAgencyAct2008.index, IndiaLaw.Corpus.A.UnlawfulActivitiesPreventionAct1967.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"unlawful-activities-prevention-act-1967", "2", "(1)(p)(i)"⟩, ⟨"unlawful-activities-prevention-act-1967", "2", "(ii)"⟩, "sub-clause (ii)"⟩,
  ⟨⟨"unlawful-activities-prevention-act-1967", "35", "(2)"⟩, ⟨"unlawful-activities-prevention-act-1967", "35", "(1)(a)"⟩, "clause (a) of sub-section (1)"⟩,
  ⟨⟨"unlawful-activities-prevention-act-1967", "36", "(1)"⟩, ⟨"unlawful-activities-prevention-act-1967", "35", "(1)(c)"⟩, "clause (c) of sub-section (1) of section 35"⟩,
  ⟨⟨"unlawful-activities-prevention-act-1967", "54", "(ii)(viii)"⟩, ⟨"unlawful-activities-prevention-act-1967", "15", "/expl1"⟩, "clause (b) of Explanation to section 15"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.UnlawfulActivitiesPreventionAct1967
