import IndiaLaw.Corpus.R.MajorityAct1875

namespace IndiaLaw.Corpus.R.MajorityAct1875
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"majority-act-1875", "3", "(2)"⟩, ⟨"majority-act-1875", "1", ""⟩, "section 1"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.MajorityAct1875
