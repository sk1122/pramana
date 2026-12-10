import IndiaLaw.Corpus.R.SirDinshawManockjeePetitAct1893

namespace IndiaLaw.Corpus.R.SirDinshawManockjeePetitAct1893
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"sir-dinshaw-manockjee-petit-act-1893", "12", ""⟩, ⟨"sir-dinshaw-manockjee-petit-act-1893", "16", ""⟩, "section 16"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.SirDinshawManockjeePetitAct1893
