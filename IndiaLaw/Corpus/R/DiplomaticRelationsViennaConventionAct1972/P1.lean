import IndiaLaw.Corpus.R.DiplomaticRelationsViennaConventionAct1972

namespace IndiaLaw.Corpus.R.DiplomaticRelationsViennaConventionAct1972
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"diplomatic-relations-vienna-convention-act-1972", "11", ""⟩, ⟨"diplomatic-relations-vienna-convention-act-1972", "2", ""⟩, "section 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.DiplomaticRelationsViennaConventionAct1972
