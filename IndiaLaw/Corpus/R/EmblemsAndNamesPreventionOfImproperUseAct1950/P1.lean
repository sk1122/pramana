import IndiaLaw.Corpus.R.EmblemsAndNamesPreventionOfImproperUseAct1950

namespace IndiaLaw.Corpus.R.EmblemsAndNamesPreventionOfImproperUseAct1950
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"emblems-and-names-prevention-of-improper-use-act-1950", "4", "(1)(a)"⟩, ⟨"emblems-and-names-prevention-of-improper-use-act-1950", "3", ""⟩, "section 3"⟩,
  ⟨⟨"emblems-and-names-prevention-of-improper-use-act-1950", "5", ""⟩, ⟨"emblems-and-names-prevention-of-improper-use-act-1950", "3", ""⟩, "section 3"⟩,
  ⟨⟨"emblems-and-names-prevention-of-improper-use-act-1950", "9", "(2)"⟩, ⟨"emblems-and-names-prevention-of-improper-use-act-1950", "2", ""⟩, "sections 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.EmblemsAndNamesPreventionOfImproperUseAct1950
