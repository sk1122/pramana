import IndiaLaw.Corpus.R.SaraisAct1867

namespace IndiaLaw.Corpus.R.SaraisAct1867
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"sarais-act-1867", "11", ""⟩, ⟨"sarais-act-1867", "14", ""⟩, "section 14"⟩,
  ⟨⟨"sarais-act-1867", "16", ""⟩, ⟨"sarais-act-1867", "8", ""⟩, "section 8"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.SaraisAct1867
