import IndiaLaw.Corpus.R.UnionTerritoriesStampAndCourtFeesLawsAct1961

namespace IndiaLaw.Corpus.R.UnionTerritoriesStampAndCourtFeesLawsAct1961
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"union-territories-stamp-and-court-fees-laws-act-1961", "6", ""⟩, ⟨"union-territories-stamp-and-court-fees-laws-act-1961", "5", ""⟩, "section 5"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.UnionTerritoriesStampAndCourtFeesLawsAct1961
