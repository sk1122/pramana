import IndiaLaw.Corpus.R.AfricanDevelopmentBankAct1983

namespace IndiaLaw.Corpus.R.AfricanDevelopmentBankAct1983
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"african-development-bank-act-1983", "7", ""⟩, ⟨"african-development-bank-act-1983", "5", "(2)"⟩, "sub-section (2) of section 5"⟩,
  ⟨⟨"african-development-bank-act-1983", "7", ""⟩, ⟨"african-development-bank-act-1983", "6", ""⟩, "section 6"⟩,
  ⟨⟨"african-development-bank-act-1983", "7", ""⟩, ⟨"african-development-bank-act-1983", "5", ""⟩, "section 5"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.AfricanDevelopmentBankAct1983
