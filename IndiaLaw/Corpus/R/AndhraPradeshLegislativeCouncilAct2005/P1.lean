import IndiaLaw.Corpus.R.AndhraPradeshLegislativeCouncilAct2005

namespace IndiaLaw.Corpus.R.AndhraPradeshLegislativeCouncilAct2005
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"andhra-pradesh-legislative-council-act-2005", "8", ""⟩, ⟨"representation-of-the-people-act-1951", "15A", ""⟩, "section 15A of the Representation of the People Act, 1951"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.AndhraPradeshLegislativeCouncilAct2005
