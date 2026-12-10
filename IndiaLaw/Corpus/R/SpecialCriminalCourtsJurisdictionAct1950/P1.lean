import IndiaLaw.Corpus.R.SpecialCriminalCourtsJurisdictionAct1950

namespace IndiaLaw.Corpus.R.SpecialCriminalCourtsJurisdictionAct1950
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"special-criminal-courts-jurisdiction-act-1950", "5", "(2)"⟩, ⟨"special-criminal-courts-jurisdiction-act-1950", "2", ""⟩, "section 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.SpecialCriminalCourtsJurisdictionAct1950
