import IndiaLaw.Corpus.R.MaritimeAntiPiracyAct2022

namespace IndiaLaw.Corpus.R.MaritimeAntiPiracyAct2022
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"maritime-anti-piracy-act-2022", "2", "(1)(d)"⟩, ⟨"maritime-anti-piracy-act-2022", "8", ""⟩, "section 8"⟩,
  ⟨⟨"maritime-anti-piracy-act-2022", "2", "(1)(i)(iii)"⟩, ⟨"maritime-anti-piracy-act-2022", "2", "(1)(i)(i)"⟩, "sub-clause (i) or sub-clause (ii)"⟩,
  ⟨⟨"maritime-anti-piracy-act-2022", "2", "(1)(i)(iii)"⟩, ⟨"maritime-anti-piracy-act-2022", "2", "(1)(i)(ii)"⟩, "sub-clause (i) or sub-clause (ii)"⟩,
  ⟨⟨"maritime-anti-piracy-act-2022", "2", "(1)(i)(i)"⟩, ⟨"maritime-anti-piracy-act-2022", "2", "(1)(i)(i)"⟩, "sub-clause (i)"⟩,
  ⟨⟨"maritime-anti-piracy-act-2022", "7", "(2)"⟩, ⟨"maritime-anti-piracy-act-2022", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"maritime-anti-piracy-act-2022", "10", "(1)(a)"⟩, ⟨"maritime-anti-piracy-act-2022", "8", "(i)"⟩, "clause (i) of section 8"⟩,
  ⟨⟨"maritime-anti-piracy-act-2022", "10", "(2)"⟩, ⟨"maritime-anti-piracy-act-2022", "10", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.MaritimeAntiPiracyAct2022
