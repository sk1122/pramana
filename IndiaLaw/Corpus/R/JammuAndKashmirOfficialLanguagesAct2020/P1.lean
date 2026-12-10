import IndiaLaw.Corpus.R.JammuAndKashmirOfficialLanguagesAct2020

namespace IndiaLaw.Corpus.R.JammuAndKashmirOfficialLanguagesAct2020
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"jammu-and-kashmir-official-languages-act-2020", "4", "(2)"⟩, ⟨"jammu-and-kashmir-official-languages-act-2020", "4", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"jammu-and-kashmir-official-languages-act-2020", "4", "(2)"⟩, ⟨"jammu-and-kashmir-reorganisation-act-2019", "47", ""⟩, "Section 47 of the Jammu and Kashmir Reorganisation Act, 2019"⟩,
  ⟨⟨"jammu-and-kashmir-official-languages-act-2020", "4", "(2)"⟩, ⟨"jammu-and-kashmir-reorganisation-act-2019", "73", ""⟩, "Section 73 of the said Act"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.JammuAndKashmirOfficialLanguagesAct2020
