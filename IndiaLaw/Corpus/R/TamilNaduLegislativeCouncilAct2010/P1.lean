import IndiaLaw.Corpus.R.TamilNaduLegislativeCouncilAct2010

namespace IndiaLaw.Corpus.R.TamilNaduLegislativeCouncilAct2010
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"tamil-nadu-legislative-council-act-2010", "7", ""⟩, ⟨"representation-of-the-people-act-1951", "15A", ""⟩, "section 15A of the Representation of the People Act, 1951"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.TamilNaduLegislativeCouncilAct2010
