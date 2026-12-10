import IndiaLaw.Corpus.R.MarineInsuranceAct1963

namespace IndiaLaw.Corpus.R.MarineInsuranceAct1963
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"marine-insurance-act-1963", "2", "(a)"⟩, ⟨"marine-insurance-act-1963", "3", ""⟩, "section 3"⟩,
  ⟨⟨"marine-insurance-act-1963", "90", ""⟩, ⟨"marine-insurance-act-1963", "17", ""⟩, "sections 17, 52, 53 and 79"⟩,
  ⟨⟨"marine-insurance-act-1963", "90", ""⟩, ⟨"marine-insurance-act-1963", "52", ""⟩, "sections 17, 52, 53 and 79"⟩,
  ⟨⟨"marine-insurance-act-1963", "90", ""⟩, ⟨"marine-insurance-act-1963", "53", ""⟩, "sections 17, 52, 53 and 79"⟩,
  ⟨⟨"marine-insurance-act-1963", "90", ""⟩, ⟨"marine-insurance-act-1963", "79", ""⟩, "sections 17, 52, 53 and 79"⟩,
  ⟨⟨"marine-insurance-act-1963", "91", ""⟩, ⟨"marine-insurance-act-1963", "24", ""⟩, "section 24"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.MarineInsuranceAct1963
