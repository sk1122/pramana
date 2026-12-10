import IndiaLaw.Corpus.R.DelhiSpecialPoliceEstablishmentAct1946

namespace IndiaLaw.Corpus.R.DelhiSpecialPoliceEstablishmentAct1946
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"delhi-special-police-establishment-act-1946", "2", "(1)"⟩, ⟨"delhi-special-police-establishment-act-1946", "3", ""⟩, "section 3"⟩,
  ⟨⟨"delhi-special-police-establishment-act-1946", "4", "(2)"⟩, ⟨"delhi-special-police-establishment-act-1946", "4", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"delhi-special-police-establishment-act-1946", "4B", "(1)"⟩, ⟨"delhi-special-police-establishment-act-1946", "4A", "(1)"⟩, "sub-section (1) of section 4A"⟩,
  ⟨⟨"delhi-special-police-establishment-act-1946", "4B", "(2)"⟩, ⟨"delhi-special-police-establishment-act-1946", "4A", "(1)"⟩, "sub-section (1) of section 4A"⟩,
  ⟨⟨"delhi-special-police-establishment-act-1946", "4C", "(2)"⟩, ⟨"delhi-special-police-establishment-act-1946", "4C", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"delhi-special-police-establishment-act-1946", "5", "(1)"⟩, ⟨"delhi-special-police-establishment-act-1946", "3", ""⟩, "section 3"⟩,
  ⟨⟨"delhi-special-police-establishment-act-1946", "5", "(2)"⟩, ⟨"delhi-special-police-establishment-act-1946", "5", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"delhi-special-police-establishment-act-1946", "5", "(3)"⟩, ⟨"delhi-special-police-establishment-act-1946", "5", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"delhi-special-police-establishment-act-1946", "5", "(3)"⟩, ⟨"delhi-special-police-establishment-act-1946", "5", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"delhi-special-police-establishment-act-1946", "6", ""⟩, ⟨"delhi-special-police-establishment-act-1946", "5", ""⟩, "section 5"⟩,
  ⟨⟨"delhi-special-police-establishment-act-1946", "6A", "(2)"⟩, ⟨"delhi-special-police-establishment-act-1946", "6A", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.DelhiSpecialPoliceEstablishmentAct1946
