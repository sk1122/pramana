import IndiaLaw.Corpus.R.DadraAndNagarHaveliAct1961

namespace IndiaLaw.Corpus.R.DadraAndNagarHaveliAct1961
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"dadra-and-nagar-haveli-act-1961", "3", "(2)(a)"⟩, ⟨"dadra-and-nagar-haveli-act-1961", "4", ""⟩, "section 4"⟩,
  ⟨⟨"dadra-and-nagar-haveli-act-1961", "3", "(2)(a)"⟩, ⟨"dadra-and-nagar-haveli-act-1961", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"dadra-and-nagar-haveli-act-1961", "3", "(3)"⟩, ⟨"dadra-and-nagar-haveli-act-1961", "4", ""⟩, "section 4"⟩,
  ⟨⟨"dadra-and-nagar-haveli-act-1961", "13", "(2)"⟩, ⟨"dadra-and-nagar-haveli-act-1961", "13", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.DadraAndNagarHaveliAct1961
