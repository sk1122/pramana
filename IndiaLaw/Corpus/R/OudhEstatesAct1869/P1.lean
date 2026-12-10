import IndiaLaw.Corpus.R.OudhEstatesAct1869

namespace IndiaLaw.Corpus.R.OudhEstatesAct1869
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"oudh-estates-act-1869", "33", ""⟩, ⟨"oudh-estates-act-1869", "3", ""⟩, "section 3"⟩,
  ⟨⟨"oudh-estates-act-1869", "33", ""⟩, ⟨"oudh-estates-act-1869", "4", ""⟩, "section 4"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.OudhEstatesAct1869
