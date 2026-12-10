import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ConservationOfForeignExchangeAndPreventionOfSmugglingActivitiesAct1974
import IndiaLaw.Corpus.A.CustomsAct1962
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.PreventionOfIllicitTrafficInNarcoticDrugsAndPsychotropicSubstancesAct1988

namespace IndiaLaw.Corpus.R.ConservationOfForeignExchangeAndPreventionOfSmugglingActivitiesAct1974
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ConservationOfForeignExchangeAndPreventionOfSmugglingActivitiesAct1974.index, IndiaLaw.Corpus.A.CustomsAct1962.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.PreventionOfIllicitTrafficInNarcoticDrugsAndPsychotropicSubstancesAct1988.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"conservation-of-foreign-exchange-and-prevention-of-smuggling-activities-act-1974", "5A", "(b)"⟩, ⟨"conservation-of-foreign-exchange-and-prevention-of-smuggling-activities-act-1974", "3", "(1)"⟩, "sub-section (1)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"conservation-of-foreign-exchange-and-prevention-of-smuggling-activities-act-1974", "2", "(d)"⟩, ⟨"customs-act-1962", "2", "(28)"⟩, "clause (28) of section 2 of the Customs Act, 1962"⟩,
  ⟨⟨"conservation-of-foreign-exchange-and-prevention-of-smuggling-activities-act-1974", "5", "(a)"⟩, ⟨"conservation-of-foreign-exchange-and-prevention-of-smuggling-activities-act-1974", "5", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"conservation-of-foreign-exchange-and-prevention-of-smuggling-activities-act-1974", "12A", "(6)(ii)"⟩, ⟨"conservation-of-foreign-exchange-and-prevention-of-smuggling-activities-act-1974", "9", "(3)"⟩, "sub-section (3) of section 9"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.ConservationOfForeignExchangeAndPreventionOfSmugglingActivitiesAct1974
