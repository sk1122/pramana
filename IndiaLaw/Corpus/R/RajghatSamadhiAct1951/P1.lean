import IndiaLaw.Corpus.R.RajghatSamadhiAct1951

namespace IndiaLaw.Corpus.R.RajghatSamadhiAct1951
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"rajghat-samadhi-act-1951", "4", "(2)"⟩, ⟨"rajghat-samadhi-act-1951", "4", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"rajghat-samadhi-act-1951", "4", "(4)"⟩, ⟨"rajghat-samadhi-act-1951", "4", "(1)(d)"⟩, "clause (d) of sub-section (1)"⟩,
  ⟨⟨"rajghat-samadhi-act-1951", "8", ""⟩, ⟨"rajghat-samadhi-act-1951", "2", ""⟩, "section 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.RajghatSamadhiAct1951
