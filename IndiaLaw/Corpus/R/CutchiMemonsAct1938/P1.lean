import IndiaLaw.Corpus.R.CutchiMemonsAct1938

namespace IndiaLaw.Corpus.R.CutchiMemonsAct1938
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"cutchi-memons-act-1938", "2", ""⟩, ⟨"cutchi-memons-act-1938", "3", ""⟩, "section 3"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.CutchiMemonsAct1938
