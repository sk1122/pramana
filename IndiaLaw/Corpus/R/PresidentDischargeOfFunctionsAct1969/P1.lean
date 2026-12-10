import IndiaLaw.Corpus.R.PresidentDischargeOfFunctionsAct1969

namespace IndiaLaw.Corpus.R.PresidentDischargeOfFunctionsAct1969
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"president-discharge-of-functions-act-1969", "3", "(2)"⟩, ⟨"president-discharge-of-functions-act-1969", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"president-discharge-of-functions-act-1969", "3", "(3)(a)"⟩, ⟨"president-discharge-of-functions-act-1969", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"president-discharge-of-functions-act-1969", "3", "(3)(a)(i)"⟩, ⟨"president-discharge-of-functions-act-1969", "3", "(3)(a)"⟩, "clause (a)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.PresidentDischargeOfFunctionsAct1969
