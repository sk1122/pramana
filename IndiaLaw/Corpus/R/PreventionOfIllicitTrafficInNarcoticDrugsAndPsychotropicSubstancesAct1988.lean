import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CustomsAct1962
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.PreventionOfIllicitTrafficInNarcoticDrugsAndPsychotropicSubstancesAct1988

namespace IndiaLaw.Corpus.R.PreventionOfIllicitTrafficInNarcoticDrugsAndPsychotropicSubstancesAct1988
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CustomsAct1962.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.PreventionOfIllicitTrafficInNarcoticDrugsAndPsychotropicSubstancesAct1988.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"prevention-of-illicit-traffic-in-narcotic-drugs-and-psychotropic-substances-act-1988", "6", "(b)"⟩, ⟨"prevention-of-illicit-traffic-in-narcotic-drugs-and-psychotropic-substances-act-1988", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"prevention-of-illicit-traffic-in-narcotic-drugs-and-psychotropic-substances-act-1988", "8", "(2)"⟩, ⟨"prevention-of-illicit-traffic-in-narcotic-drugs-and-psychotropic-substances-act-1988", "8", "(1)(b)"⟩, "clause (b)"⟩,
  ⟨⟨"prevention-of-illicit-traffic-in-narcotic-drugs-and-psychotropic-substances-act-1988", "10", "(2)(ii)"⟩, ⟨"prevention-of-illicit-traffic-in-narcotic-drugs-and-psychotropic-substances-act-1988", "9", "(c)"⟩, "clause (c)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"prevention-of-illicit-traffic-in-narcotic-drugs-and-psychotropic-substances-act-1988", "2", "(f)"⟩, ⟨"customs-act-1962", "2", "(28)"⟩, "clause (28) of section 2 of the Customs Act, 1962"⟩,
  ⟨⟨"prevention-of-illicit-traffic-in-narcotic-drugs-and-psychotropic-substances-act-1988", "5", "(a)"⟩, ⟨"prevention-of-illicit-traffic-in-narcotic-drugs-and-psychotropic-substances-act-1988", "5", "(b)"⟩, "clause (b)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.PreventionOfIllicitTrafficInNarcoticDrugsAndPsychotropicSubstancesAct1988
