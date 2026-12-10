import IndiaLaw.Corpus.R.UnionTerritoriesDirectElectionToTheHouseOfThePeopleAct1965

namespace IndiaLaw.Corpus.R.UnionTerritoriesDirectElectionToTheHouseOfThePeopleAct1965
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"union-territories-direct-election-to-the-house-of-the-people-act-1965", "3", ""⟩, ⟨"representation-of-the-people-act-1950", "3", ""⟩, "section 3 of the Representation of the People Act, 1950"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.UnionTerritoriesDirectElectionToTheHouseOfThePeopleAct1965
