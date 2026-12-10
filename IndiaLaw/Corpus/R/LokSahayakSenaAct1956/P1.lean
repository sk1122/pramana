import IndiaLaw.Corpus.R.LokSahayakSenaAct1956

namespace IndiaLaw.Corpus.R.LokSahayakSenaAct1956
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"lok-sahayak-sena-act-1956", "2", "(a)"⟩, ⟨"lok-sahayak-sena-act-1956", "4", ""⟩, "section 4"⟩,
  ⟨⟨"lok-sahayak-sena-act-1956", "8", "(2)"⟩, ⟨"lok-sahayak-sena-act-1956", "8", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"lok-sahayak-sena-act-1956", "11", "(2)(f)"⟩, ⟨"lok-sahayak-sena-act-1956", "10", ""⟩, "section 10"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.LokSahayakSenaAct1956
