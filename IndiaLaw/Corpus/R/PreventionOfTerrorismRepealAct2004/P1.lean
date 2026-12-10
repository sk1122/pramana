import IndiaLaw.Corpus.R.PreventionOfTerrorismRepealAct2004

namespace IndiaLaw.Corpus.R.PreventionOfTerrorismRepealAct2004
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"prevention-of-terrorism-repeal-act-2004", "2", "(5)"⟩, ⟨"prevention-of-terrorism-repeal-act-2004", "2", "(3)"⟩, "sub-section (3)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.PreventionOfTerrorismRepealAct2004
