import IndiaLaw.Corpus.R.AsianDevelopmentBankAct1966

namespace IndiaLaw.Corpus.R.AsianDevelopmentBankAct1966
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"asian-development-bank-act-1966", "7", ""⟩, ⟨"asian-development-bank-act-1966", "2", ""⟩, "section (2) of section 5"⟩,
  ⟨⟨"asian-development-bank-act-1966", "7", ""⟩, ⟨"asian-development-bank-act-1966", "6", ""⟩, "section 6"⟩,
  ⟨⟨"asian-development-bank-act-1966", "7", ""⟩, ⟨"asian-development-bank-act-1966", "5", ""⟩, "section 5"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.AsianDevelopmentBankAct1966
